	.section	__TEXT,__text,regular,pure_instructions
	.globl	_vectorSub                      ; -- Begin function vectorSub
	.p2align	2
_vectorSub:                             ; @vectorSub
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-16]!           ; 16-byte Folded Spill
	sub	sp, sp, #2384
	.cfi_def_cfa_offset 2400
	.cfi_offset w27, -8
	.cfi_offset w28, -16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	ldr	s0, [x8]
	ldr	x8, [sp]
	ldr	s1, [x8]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #1612]
	str	w9, [sp, #1608]
	ldr	w8, [sp, #1612]
	str	w8, [sp, #2380]
	ldr	w8, [sp, #2380]
	lsr	w8, w8, #31
	str	w8, [sp, #1604]
	ldr	w8, [sp, #1608]
	str	w8, [sp, #2376]
	ldr	w8, [sp, #2376]
	lsr	w8, w8, #31
	str	w8, [sp, #1600]
	ldr	w8, [sp, #1604]
	ldr	w9, [sp, #1600]
	cmp	w8, w9
	b.ne	LBB0_165
; %bb.1:
	ldr	w8, [sp, #1612]
	ldr	w9, [sp, #1608]
	ldr	w10, [sp, #1604]
	str	w8, [sp, #2016]
	str	w9, [sp, #2012]
	str	w10, [sp, #2008]
	ldr	w8, [sp, #2016]
	str	w8, [sp, #2372]
	ldr	w8, [sp, #2372]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1992]
	ldr	w8, [sp, #2016]
	str	w8, [sp, #2368]
	ldr	w8, [sp, #2368]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2004]
	ldr	w8, [sp, #2012]
	str	w8, [sp, #2364]
	ldr	w8, [sp, #2364]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1988]
	ldr	w8, [sp, #2012]
	str	w8, [sp, #2360]
	ldr	w8, [sp, #2360]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2000]
	ldr	w8, [sp, #2004]
	ldr	w9, [sp, #2000]
	sub	w8, w8, w9
	str	w8, [sp, #1980]
	ldr	w8, [sp, #1992]
	lsl	w8, w8, #7
	str	w8, [sp, #1992]
	ldr	w8, [sp, #1988]
	lsl	w8, w8, #7
	str	w8, [sp, #1988]
	ldr	w8, [sp, #1980]
	cmp	wzr, w8
	b.ge	LBB0_3
; %bb.2:
	ldr	w8, [sp, #2004]
	cmp	w8, #255
	b.eq	LBB0_82
	b	LBB0_111
LBB0_3:
	ldr	w8, [sp, #1980]
	tbz	w8, #31, LBB0_5
; %bb.4:
	ldr	w8, [sp, #2000]
	cmp	w8, #255
	b.eq	LBB0_42
	b	LBB0_71
LBB0_5:
	ldr	w8, [sp, #2004]
	cmp	w8, #255
	b.ne	LBB0_35
; %bb.6:
	ldr	w8, [sp, #1992]
	ldr	w9, [sp, #1988]
	orr	w8, w8, w9
	cbz	w8, LBB0_34
; %bb.7:
	ldr	w8, [sp, #2016]
	ldr	w9, [sp, #2012]
	str	w8, [sp, #2332]
	str	w9, [sp, #2328]
	ldr	w8, [sp, #2332]
	str	w8, [sp, #2356]
	ldr	w8, [sp, #2356]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2324]
	ldr	w8, [sp, #2332]
	str	w8, [sp, #2352]
	ldr	w8, [sp, #2352]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_9
; %bb.8:
	ldr	w8, [sp, #2352]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_9:                                 ; %float32_is_signaling_nan.exit82
	and	w8, w8, #0x1
	str	w8, [sp, #2320]
	ldr	w8, [sp, #2328]
	str	w8, [sp, #2348]
	ldr	w8, [sp, #2348]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2316]
	ldr	w8, [sp, #2328]
	str	w8, [sp, #2344]
	ldr	w8, [sp, #2344]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_11
; %bb.10:
	ldr	w8, [sp, #2344]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_11:                                ; %float32_is_signaling_nan.exit81
	and	w8, w8, #0x1
	str	w8, [sp, #2312]
	ldr	w8, [sp, #2332]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2332]
	ldr	w8, [sp, #2328]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2328]
	ldr	w8, [sp, #2320]
	ldr	w9, [sp, #2312]
	orr	w8, w8, w9
	cbz	w8, LBB0_13
; %bb.12:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2340]
	ldr	w8, [sp, #2340]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_13:
	ldr	w8, [sp, #2320]
	cbz	w8, LBB0_20
; %bb.14:
	ldr	w8, [sp, #2312]
	cbz	w8, LBB0_16
; %bb.15:
	b	LBB0_24
LBB0_16:
	ldr	w8, [sp, #2316]
	cbz	w8, LBB0_18
; %bb.17:
	ldr	w8, [sp, #2328]
	b	LBB0_19
LBB0_18:
	ldr	w8, [sp, #2332]
LBB0_19:
	str	w8, [sp, #2336]
	b	LBB0_33
LBB0_20:
	ldr	w8, [sp, #2324]
	cbz	w8, LBB0_32
; %bb.21:
	ldr	w8, [sp, #2312]
	ldr	w9, [sp, #2316]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_23
; %bb.22:
	ldr	w8, [sp, #2332]
	str	w8, [sp, #2336]
	b	LBB0_33
LBB0_23:
	b	LBB0_24
LBB0_24:
	ldr	w8, [sp, #2332]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2328]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_26
; %bb.25:
	ldr	w8, [sp, #2328]
	str	w8, [sp, #2336]
	b	LBB0_33
LBB0_26:
	ldr	w8, [sp, #2328]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2332]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_28
; %bb.27:
	ldr	w8, [sp, #2332]
	str	w8, [sp, #2336]
	b	LBB0_33
LBB0_28:
	ldr	w8, [sp, #2332]
	ldr	w9, [sp, #2328]
	cmp	w8, w9
	b.hs	LBB0_30
; %bb.29:
	ldr	w8, [sp, #2332]
	b	LBB0_31
LBB0_30:
	ldr	w8, [sp, #2328]
LBB0_31:
	str	w8, [sp, #2336]
	b	LBB0_33
LBB0_32:
	ldr	w8, [sp, #2328]
	str	w8, [sp, #2336]
LBB0_33:                                ; %propagateFloat32NaN.exit80
	ldr	w8, [sp, #2336]
	str	w8, [sp, #2020]
	b	LBB0_164
LBB0_34:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2308]
	ldr	w8, [sp, #2308]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #2020]
	b	LBB0_164
LBB0_35:
	ldr	w8, [sp, #2004]
	cbnz	w8, LBB0_37
; %bb.36:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #2004]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #2000]
LBB0_37:
	ldr	w8, [sp, #1988]
	ldr	w9, [sp, #1992]
	cmp	w8, w9
	b.hs	LBB0_39
; %bb.38:
	b	LBB0_121
LBB0_39:
	ldr	w8, [sp, #1992]
	ldr	w9, [sp, #1988]
	cmp	w8, w9
	b.hs	LBB0_41
; %bb.40:
	b	LBB0_81
LBB0_41:
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2304]
	str	wzr, [sp, #2300]
	str	wzr, [sp, #2296]
	ldr	w8, [sp, #2304]
	ldr	w9, [sp, #2300]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2296]
	add	w8, w8, w9
	str	w8, [sp, #2020]
	b	LBB0_164
LBB0_42:
	ldr	w8, [sp, #1988]
	cbz	w8, LBB0_70
; %bb.43:
	ldr	w8, [sp, #2016]
	ldr	w9, [sp, #2012]
	str	w8, [sp, #2268]
	str	w9, [sp, #2264]
	ldr	w8, [sp, #2268]
	str	w8, [sp, #2292]
	ldr	w8, [sp, #2292]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2260]
	ldr	w8, [sp, #2268]
	str	w8, [sp, #2288]
	ldr	w8, [sp, #2288]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_45
; %bb.44:
	ldr	w8, [sp, #2288]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_45:                                ; %float32_is_signaling_nan.exit79
	and	w8, w8, #0x1
	str	w8, [sp, #2256]
	ldr	w8, [sp, #2264]
	str	w8, [sp, #2284]
	ldr	w8, [sp, #2284]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2252]
	ldr	w8, [sp, #2264]
	str	w8, [sp, #2280]
	ldr	w8, [sp, #2280]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_47
; %bb.46:
	ldr	w8, [sp, #2280]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_47:                                ; %float32_is_signaling_nan.exit78
	and	w8, w8, #0x1
	str	w8, [sp, #2248]
	ldr	w8, [sp, #2268]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2268]
	ldr	w8, [sp, #2264]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2264]
	ldr	w8, [sp, #2256]
	ldr	w9, [sp, #2248]
	orr	w8, w8, w9
	cbz	w8, LBB0_49
; %bb.48:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2276]
	ldr	w8, [sp, #2276]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_49:
	ldr	w8, [sp, #2256]
	cbz	w8, LBB0_56
; %bb.50:
	ldr	w8, [sp, #2248]
	cbz	w8, LBB0_52
; %bb.51:
	b	LBB0_60
LBB0_52:
	ldr	w8, [sp, #2252]
	cbz	w8, LBB0_54
; %bb.53:
	ldr	w8, [sp, #2264]
	b	LBB0_55
LBB0_54:
	ldr	w8, [sp, #2268]
LBB0_55:
	str	w8, [sp, #2272]
	b	LBB0_69
LBB0_56:
	ldr	w8, [sp, #2260]
	cbz	w8, LBB0_68
; %bb.57:
	ldr	w8, [sp, #2248]
	ldr	w9, [sp, #2252]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_59
; %bb.58:
	ldr	w8, [sp, #2268]
	str	w8, [sp, #2272]
	b	LBB0_69
LBB0_59:
	b	LBB0_60
LBB0_60:
	ldr	w8, [sp, #2268]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2264]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_62
; %bb.61:
	ldr	w8, [sp, #2264]
	str	w8, [sp, #2272]
	b	LBB0_69
LBB0_62:
	ldr	w8, [sp, #2264]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2268]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_64
; %bb.63:
	ldr	w8, [sp, #2268]
	str	w8, [sp, #2272]
	b	LBB0_69
LBB0_64:
	ldr	w8, [sp, #2268]
	ldr	w9, [sp, #2264]
	cmp	w8, w9
	b.hs	LBB0_66
; %bb.65:
	ldr	w8, [sp, #2268]
	b	LBB0_67
LBB0_66:
	ldr	w8, [sp, #2264]
LBB0_67:
	str	w8, [sp, #2272]
	b	LBB0_69
LBB0_68:
	ldr	w8, [sp, #2264]
	str	w8, [sp, #2272]
LBB0_69:                                ; %propagateFloat32NaN.exit77
	ldr	w8, [sp, #2272]
	str	w8, [sp, #2020]
	b	LBB0_164
LBB0_70:
	ldr	w8, [sp, #2008]
	eor	w8, w8, #0x1
	str	w8, [sp, #2244]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2240]
	str	wzr, [sp, #2236]
	ldr	w8, [sp, #2244]
	ldr	w9, [sp, #2240]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2236]
	add	w8, w8, w9
	str	w8, [sp, #2020]
	b	LBB0_164
LBB0_71:
	ldr	w8, [sp, #2004]
	cbnz	w8, LBB0_73
; %bb.72:
	ldr	w8, [sp, #1980]
	add	w8, w8, #1
	str	w8, [sp, #1980]
	b	LBB0_74
LBB0_73:
	ldr	w8, [sp, #1992]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1992]
LBB0_74:
	ldr	w8, [sp, #1992]
	ldr	w9, [sp, #1980]
	neg	w9, w9
	str	w8, [sp, #2232]
	str	w9, [sp, #2228]
	add	x8, sp, #1992
	str	x8, [sp, #2216]
	ldr	w8, [sp, #2228]
	cbnz	w8, LBB0_76
; %bb.75:
	ldr	w8, [sp, #2232]
	str	w8, [sp, #2212]
	b	LBB0_80
LBB0_76:
	ldr	w8, [sp, #2228]
	cmp	w8, #32
	b.ge	LBB0_78
; %bb.77:
	ldr	w8, [sp, #2232]
	ldr	w9, [sp, #2228]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2232]
	ldr	w10, [sp, #2228]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2212]
	b	LBB0_79
LBB0_78:
	ldr	w8, [sp, #2232]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2212]
LBB0_79:
	b	LBB0_80
LBB0_80:                                ; %shift32RightJamming.exit76
	ldr	w8, [sp, #2212]
	ldr	x9, [sp, #2216]
	str	w8, [x9]
	ldr	w8, [sp, #1988]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1988]
LBB0_81:
	ldr	w8, [sp, #1988]
	ldr	w9, [sp, #1992]
	sub	w8, w8, w9
	str	w8, [sp, #1984]
	ldr	w8, [sp, #2000]
	str	w8, [sp, #1996]
	ldr	w8, [sp, #2008]
	eor	w8, w8, #0x1
	str	w8, [sp, #2008]
	b	LBB0_122
LBB0_82:
	ldr	w8, [sp, #1992]
	cbz	w8, LBB0_110
; %bb.83:
	ldr	w8, [sp, #2016]
	ldr	w9, [sp, #2012]
	str	w8, [sp, #2184]
	str	w9, [sp, #2180]
	ldr	w8, [sp, #2184]
	str	w8, [sp, #2208]
	ldr	w8, [sp, #2208]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2176]
	ldr	w8, [sp, #2184]
	str	w8, [sp, #2204]
	ldr	w8, [sp, #2204]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_85
; %bb.84:
	ldr	w8, [sp, #2204]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_85:                                ; %float32_is_signaling_nan.exit75
	and	w8, w8, #0x1
	str	w8, [sp, #2172]
	ldr	w8, [sp, #2180]
	str	w8, [sp, #2200]
	ldr	w8, [sp, #2200]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2168]
	ldr	w8, [sp, #2180]
	str	w8, [sp, #2196]
	ldr	w8, [sp, #2196]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_87
; %bb.86:
	ldr	w8, [sp, #2196]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_87:                                ; %float32_is_signaling_nan.exit74
	and	w8, w8, #0x1
	str	w8, [sp, #2164]
	ldr	w8, [sp, #2184]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2184]
	ldr	w8, [sp, #2180]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2180]
	ldr	w8, [sp, #2172]
	ldr	w9, [sp, #2164]
	orr	w8, w8, w9
	cbz	w8, LBB0_89
; %bb.88:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2192]
	ldr	w8, [sp, #2192]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_89:
	ldr	w8, [sp, #2172]
	cbz	w8, LBB0_96
; %bb.90:
	ldr	w8, [sp, #2164]
	cbz	w8, LBB0_92
; %bb.91:
	b	LBB0_100
LBB0_92:
	ldr	w8, [sp, #2168]
	cbz	w8, LBB0_94
; %bb.93:
	ldr	w8, [sp, #2180]
	b	LBB0_95
LBB0_94:
	ldr	w8, [sp, #2184]
LBB0_95:
	str	w8, [sp, #2188]
	b	LBB0_109
LBB0_96:
	ldr	w8, [sp, #2176]
	cbz	w8, LBB0_108
; %bb.97:
	ldr	w8, [sp, #2164]
	ldr	w9, [sp, #2168]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_99
; %bb.98:
	ldr	w8, [sp, #2184]
	str	w8, [sp, #2188]
	b	LBB0_109
LBB0_99:
	b	LBB0_100
LBB0_100:
	ldr	w8, [sp, #2184]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2180]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_102
; %bb.101:
	ldr	w8, [sp, #2180]
	str	w8, [sp, #2188]
	b	LBB0_109
LBB0_102:
	ldr	w8, [sp, #2180]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2184]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_104
; %bb.103:
	ldr	w8, [sp, #2184]
	str	w8, [sp, #2188]
	b	LBB0_109
LBB0_104:
	ldr	w8, [sp, #2184]
	ldr	w9, [sp, #2180]
	cmp	w8, w9
	b.hs	LBB0_106
; %bb.105:
	ldr	w8, [sp, #2184]
	b	LBB0_107
LBB0_106:
	ldr	w8, [sp, #2180]
LBB0_107:
	str	w8, [sp, #2188]
	b	LBB0_109
LBB0_108:
	ldr	w8, [sp, #2180]
	str	w8, [sp, #2188]
LBB0_109:                               ; %propagateFloat32NaN.exit73
	ldr	w8, [sp, #2188]
	str	w8, [sp, #2020]
	b	LBB0_164
LBB0_110:
	ldr	w8, [sp, #2016]
	str	w8, [sp, #2020]
	b	LBB0_164
LBB0_111:
	ldr	w8, [sp, #2000]
	cbnz	w8, LBB0_113
; %bb.112:
	ldr	w8, [sp, #1980]
	sub	w8, w8, #1
	str	w8, [sp, #1980]
	b	LBB0_114
LBB0_113:
	ldr	w8, [sp, #1988]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1988]
LBB0_114:
	ldr	w8, [sp, #1988]
	ldr	w9, [sp, #1980]
	str	w8, [sp, #2160]
	str	w9, [sp, #2156]
	add	x8, sp, #1988
	str	x8, [sp, #2144]
	ldr	w8, [sp, #2156]
	cbnz	w8, LBB0_116
; %bb.115:
	ldr	w8, [sp, #2160]
	str	w8, [sp, #2140]
	b	LBB0_120
LBB0_116:
	ldr	w8, [sp, #2156]
	cmp	w8, #32
	b.ge	LBB0_118
; %bb.117:
	ldr	w8, [sp, #2160]
	ldr	w9, [sp, #2156]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2160]
	ldr	w10, [sp, #2156]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2140]
	b	LBB0_119
LBB0_118:
	ldr	w8, [sp, #2160]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2140]
LBB0_119:
	b	LBB0_120
LBB0_120:                               ; %shift32RightJamming.exit72
	ldr	w8, [sp, #2140]
	ldr	x9, [sp, #2144]
	str	w8, [x9]
	ldr	w8, [sp, #1992]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1992]
LBB0_121:
	ldr	w8, [sp, #1992]
	ldr	w9, [sp, #1988]
	sub	w8, w8, w9
	str	w8, [sp, #1984]
	ldr	w8, [sp, #2004]
	str	w8, [sp, #1996]
LBB0_122:
	ldr	w8, [sp, #1996]
	sub	w8, w8, #1
	str	w8, [sp, #1996]
	ldr	w8, [sp, #2008]
	ldr	w9, [sp, #1996]
	ldr	w10, [sp, #1984]
	str	w8, [sp, #2036]
	str	w9, [sp, #2032]
	str	w10, [sp, #2028]
	ldr	w8, [sp, #2028]
	str	w8, [sp, #2136]
	str	wzr, [sp, #2132]
	ldr	w8, [sp, #2136]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_124
; %bb.123:
	ldr	w8, [sp, #2132]
	add	w8, w8, #16
	str	w8, [sp, #2132]
	ldr	w8, [sp, #2136]
	lsl	w8, w8, #16
	str	w8, [sp, #2136]
LBB0_124:
	ldr	w8, [sp, #2136]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_126
; %bb.125:
	ldr	w8, [sp, #2132]
	add	w8, w8, #8
	str	w8, [sp, #2132]
	ldr	w8, [sp, #2136]
	lsl	w8, w8, #8
	str	w8, [sp, #2136]
LBB0_126:                               ; %countLeadingZeros32.exit71
	ldr	w8, [sp, #2136]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #2132]
	add	w8, w9, w8
	str	w8, [sp, #2132]
	ldr	w8, [sp, #2132]
	sub	w8, w8, #1
	str	w8, [sp, #2024]
	ldr	w8, [sp, #2036]
	ldr	w9, [sp, #2032]
	ldr	w10, [sp, #2024]
	sub	w9, w9, w10
	ldr	w10, [sp, #2028]
	ldr	w11, [sp, #2024]
	lsl	w10, w10, w11
	str	w8, [sp, #2068]
	str	w9, [sp, #2064]
	str	w10, [sp, #2060]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #2056]
	ldr	w8, [sp, #2056]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2052]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #2048]
	ldr	w8, [sp, #2052]
	cbnz	w8, LBB0_138
; %bb.127:
	ldr	w8, [sp, #2056]
	cmp	w8, #1
	b.ne	LBB0_129
; %bb.128:
	str	wzr, [sp, #2048]
	b	LBB0_137
LBB0_129:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #2048]
	ldr	w8, [sp, #2068]
	cbz	w8, LBB0_133
; %bb.130:
	ldr	w8, [sp, #2056]
	cmp	w8, #3
	b.ne	LBB0_132
; %bb.131:
	str	wzr, [sp, #2048]
LBB0_132:
	b	LBB0_136
LBB0_133:
	ldr	w8, [sp, #2056]
	cmp	w8, #2
	b.ne	LBB0_135
; %bb.134:
	str	wzr, [sp, #2048]
LBB0_135:
	b	LBB0_136
LBB0_136:
	b	LBB0_137
LBB0_137:
	b	LBB0_138
LBB0_138:
	ldr	w8, [sp, #2060]
	and	w8, w8, #0x7f
	str	w8, [sp, #2044]
	ldr	w8, [sp, #2064]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_158
; %bb.139:
	ldr	w8, [sp, #2064]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_142
; %bb.140:
	ldr	w8, [sp, #2064]
	cmp	w8, #253
	b.ne	LBB0_143
; %bb.141:
	ldr	w8, [sp, #2060]
	ldr	w9, [sp, #2048]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_143
LBB0_142:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #2128]
	ldr	w8, [sp, #2128]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #2068]
	str	w8, [sp, #2124]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2120]
	str	wzr, [sp, #2116]
	ldr	w8, [sp, #2124]
	ldr	w9, [sp, #2120]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2116]
	add	w8, w8, w9
	ldr	w9, [sp, #2048]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #2072]
	b	LBB0_163
LBB0_143:
	ldr	w8, [sp, #2064]
	tbz	w8, #31, LBB0_157
; %bb.144:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_147
; %bb.145:
	ldr	w9, [sp, #2064]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_147
; %bb.146:
	ldr	w8, [sp, #2060]
	ldr	w9, [sp, #2048]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_147:
	and	w8, w8, #0x1
	str	w8, [sp, #2040]
	ldr	w8, [sp, #2060]
	ldr	w9, [sp, #2064]
	neg	w9, w9
	str	w8, [sp, #2112]
	str	w9, [sp, #2108]
	add	x8, sp, #2060
	str	x8, [sp, #2096]
	ldr	w8, [sp, #2108]
	cbnz	w8, LBB0_149
; %bb.148:
	ldr	w8, [sp, #2112]
	str	w8, [sp, #2092]
	b	LBB0_153
LBB0_149:
	ldr	w8, [sp, #2108]
	cmp	w8, #32
	b.ge	LBB0_151
; %bb.150:
	ldr	w8, [sp, #2112]
	ldr	w9, [sp, #2108]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2112]
	ldr	w10, [sp, #2108]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2092]
	b	LBB0_152
LBB0_151:
	ldr	w8, [sp, #2112]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2092]
LBB0_152:
	b	LBB0_153
LBB0_153:                               ; %shift32RightJamming.exit70
	ldr	w8, [sp, #2092]
	ldr	x9, [sp, #2096]
	str	w8, [x9]
	str	wzr, [sp, #2064]
	ldr	w8, [sp, #2060]
	and	w8, w8, #0x7f
	str	w8, [sp, #2044]
	ldr	w8, [sp, #2040]
	cbz	w8, LBB0_156
; %bb.154:
	ldr	w8, [sp, #2044]
	cbz	w8, LBB0_156
; %bb.155:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #2088]
	ldr	w8, [sp, #2088]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_156:
	b	LBB0_157
LBB0_157:
	b	LBB0_158
LBB0_158:
	ldr	w8, [sp, #2044]
	cbz	w8, LBB0_160
; %bb.159:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_160:
	ldr	w8, [sp, #2060]
	ldr	w9, [sp, #2048]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #2060]
	ldr	w8, [sp, #2044]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #2052]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #2060]
	and	w8, w9, w8
	str	w8, [sp, #2060]
	ldr	w8, [sp, #2060]
	cbnz	w8, LBB0_162
; %bb.161:
	str	wzr, [sp, #2064]
LBB0_162:
	ldr	w8, [sp, #2068]
	ldr	w9, [sp, #2064]
	ldr	w10, [sp, #2060]
	str	w8, [sp, #2084]
	str	w9, [sp, #2080]
	str	w10, [sp, #2076]
	ldr	w8, [sp, #2084]
	ldr	w9, [sp, #2080]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2076]
	add	w8, w8, w9
	str	w8, [sp, #2072]
LBB0_163:                               ; %roundAndPackFloat32.exit69
	ldr	w8, [sp, #2072]
	str	w8, [sp, #2020]
LBB0_164:                               ; %subFloat32Sigs.exit68
	ldr	w8, [sp, #2020]
	str	w8, [sp, #1616]
	b	LBB0_322
LBB0_165:
	ldr	w8, [sp, #1612]
	ldr	w9, [sp, #1608]
	ldr	w10, [sp, #1604]
	str	w8, [sp, #1656]
	str	w9, [sp, #1652]
	str	w10, [sp, #1648]
	ldr	w8, [sp, #1656]
	str	w8, [sp, #1976]
	ldr	w8, [sp, #1976]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1632]
	ldr	w8, [sp, #1656]
	str	w8, [sp, #1972]
	ldr	w8, [sp, #1972]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1644]
	ldr	w8, [sp, #1652]
	str	w8, [sp, #1968]
	ldr	w8, [sp, #1968]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1628]
	ldr	w8, [sp, #1652]
	str	w8, [sp, #1964]
	ldr	w8, [sp, #1964]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1640]
	ldr	w8, [sp, #1644]
	ldr	w9, [sp, #1640]
	sub	w8, w8, w9
	str	w8, [sp, #1620]
	ldr	w8, [sp, #1632]
	lsl	w8, w8, #6
	str	w8, [sp, #1632]
	ldr	w8, [sp, #1628]
	lsl	w8, w8, #6
	str	w8, [sp, #1628]
	ldr	w8, [sp, #1620]
	cmp	wzr, w8
	b.ge	LBB0_206
; %bb.166:
	ldr	w8, [sp, #1644]
	cmp	w8, #255
	b.ne	LBB0_196
; %bb.167:
	ldr	w8, [sp, #1632]
	cbz	w8, LBB0_195
; %bb.168:
	ldr	w8, [sp, #1656]
	ldr	w9, [sp, #1652]
	str	w8, [sp, #1936]
	str	w9, [sp, #1932]
	ldr	w8, [sp, #1936]
	str	w8, [sp, #1960]
	ldr	w8, [sp, #1960]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1928]
	ldr	w8, [sp, #1936]
	str	w8, [sp, #1956]
	ldr	w8, [sp, #1956]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_170
; %bb.169:
	ldr	w8, [sp, #1956]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_170:                               ; %float32_is_signaling_nan.exit67
	and	w8, w8, #0x1
	str	w8, [sp, #1924]
	ldr	w8, [sp, #1932]
	str	w8, [sp, #1952]
	ldr	w8, [sp, #1952]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1920]
	ldr	w8, [sp, #1932]
	str	w8, [sp, #1948]
	ldr	w8, [sp, #1948]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_172
; %bb.171:
	ldr	w8, [sp, #1948]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_172:                               ; %float32_is_signaling_nan.exit66
	and	w8, w8, #0x1
	str	w8, [sp, #1916]
	ldr	w8, [sp, #1936]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1936]
	ldr	w8, [sp, #1932]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1932]
	ldr	w8, [sp, #1924]
	ldr	w9, [sp, #1916]
	orr	w8, w8, w9
	cbz	w8, LBB0_174
; %bb.173:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1944]
	ldr	w8, [sp, #1944]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_174:
	ldr	w8, [sp, #1924]
	cbz	w8, LBB0_181
; %bb.175:
	ldr	w8, [sp, #1916]
	cbz	w8, LBB0_177
; %bb.176:
	b	LBB0_185
LBB0_177:
	ldr	w8, [sp, #1920]
	cbz	w8, LBB0_179
; %bb.178:
	ldr	w8, [sp, #1932]
	b	LBB0_180
LBB0_179:
	ldr	w8, [sp, #1936]
LBB0_180:
	str	w8, [sp, #1940]
	b	LBB0_194
LBB0_181:
	ldr	w8, [sp, #1928]
	cbz	w8, LBB0_193
; %bb.182:
	ldr	w8, [sp, #1916]
	ldr	w9, [sp, #1920]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_184
; %bb.183:
	ldr	w8, [sp, #1936]
	str	w8, [sp, #1940]
	b	LBB0_194
LBB0_184:
	b	LBB0_185
LBB0_185:
	ldr	w8, [sp, #1936]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1932]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_187
; %bb.186:
	ldr	w8, [sp, #1932]
	str	w8, [sp, #1940]
	b	LBB0_194
LBB0_187:
	ldr	w8, [sp, #1932]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1936]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_189
; %bb.188:
	ldr	w8, [sp, #1936]
	str	w8, [sp, #1940]
	b	LBB0_194
LBB0_189:
	ldr	w8, [sp, #1936]
	ldr	w9, [sp, #1932]
	cmp	w8, w9
	b.hs	LBB0_191
; %bb.190:
	ldr	w8, [sp, #1936]
	b	LBB0_192
LBB0_191:
	ldr	w8, [sp, #1932]
LBB0_192:
	str	w8, [sp, #1940]
	b	LBB0_194
LBB0_193:
	ldr	w8, [sp, #1932]
	str	w8, [sp, #1940]
LBB0_194:                               ; %propagateFloat32NaN.exit65
	ldr	w8, [sp, #1940]
	str	w8, [sp, #1660]
	b	LBB0_321
LBB0_195:
	ldr	w8, [sp, #1656]
	str	w8, [sp, #1660]
	b	LBB0_321
LBB0_196:
	ldr	w8, [sp, #1640]
	cbnz	w8, LBB0_198
; %bb.197:
	ldr	w8, [sp, #1620]
	sub	w8, w8, #1
	str	w8, [sp, #1620]
	b	LBB0_199
LBB0_198:
	ldr	w8, [sp, #1628]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1628]
LBB0_199:
	ldr	w8, [sp, #1628]
	ldr	w9, [sp, #1620]
	str	w8, [sp, #1912]
	str	w9, [sp, #1908]
	add	x8, sp, #1628
	str	x8, [sp, #1896]
	ldr	w8, [sp, #1908]
	cbnz	w8, LBB0_201
; %bb.200:
	ldr	w8, [sp, #1912]
	str	w8, [sp, #1892]
	b	LBB0_205
LBB0_201:
	ldr	w8, [sp, #1908]
	cmp	w8, #32
	b.ge	LBB0_203
; %bb.202:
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
	b	LBB0_204
LBB0_203:
	ldr	w8, [sp, #1912]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1892]
LBB0_204:
	b	LBB0_205
LBB0_205:                               ; %shift32RightJamming.exit64
	ldr	w8, [sp, #1892]
	ldr	x9, [sp, #1896]
	str	w8, [x9]
	ldr	w8, [sp, #1644]
	str	w8, [sp, #1636]
	b	LBB0_280
LBB0_206:
	ldr	w8, [sp, #1620]
	tbz	w8, #31, LBB0_247
; %bb.207:
	ldr	w8, [sp, #1640]
	cmp	w8, #255
	b.ne	LBB0_237
; %bb.208:
	ldr	w8, [sp, #1628]
	cbz	w8, LBB0_236
; %bb.209:
	ldr	w8, [sp, #1656]
	ldr	w9, [sp, #1652]
	str	w8, [sp, #1864]
	str	w9, [sp, #1860]
	ldr	w8, [sp, #1864]
	str	w8, [sp, #1888]
	ldr	w8, [sp, #1888]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1856]
	ldr	w8, [sp, #1864]
	str	w8, [sp, #1884]
	ldr	w8, [sp, #1884]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_211
; %bb.210:
	ldr	w8, [sp, #1884]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_211:                               ; %float32_is_signaling_nan.exit63
	and	w8, w8, #0x1
	str	w8, [sp, #1852]
	ldr	w8, [sp, #1860]
	str	w8, [sp, #1880]
	ldr	w8, [sp, #1880]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1848]
	ldr	w8, [sp, #1860]
	str	w8, [sp, #1876]
	ldr	w8, [sp, #1876]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_213
; %bb.212:
	ldr	w8, [sp, #1876]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_213:                               ; %float32_is_signaling_nan.exit62
	and	w8, w8, #0x1
	str	w8, [sp, #1844]
	ldr	w8, [sp, #1864]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1864]
	ldr	w8, [sp, #1860]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1860]
	ldr	w8, [sp, #1852]
	ldr	w9, [sp, #1844]
	orr	w8, w8, w9
	cbz	w8, LBB0_215
; %bb.214:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1872]
	ldr	w8, [sp, #1872]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_215:
	ldr	w8, [sp, #1852]
	cbz	w8, LBB0_222
; %bb.216:
	ldr	w8, [sp, #1844]
	cbz	w8, LBB0_218
; %bb.217:
	b	LBB0_226
LBB0_218:
	ldr	w8, [sp, #1848]
	cbz	w8, LBB0_220
; %bb.219:
	ldr	w8, [sp, #1860]
	b	LBB0_221
LBB0_220:
	ldr	w8, [sp, #1864]
LBB0_221:
	str	w8, [sp, #1868]
	b	LBB0_235
LBB0_222:
	ldr	w8, [sp, #1856]
	cbz	w8, LBB0_234
; %bb.223:
	ldr	w8, [sp, #1844]
	ldr	w9, [sp, #1848]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_225
; %bb.224:
	ldr	w8, [sp, #1864]
	str	w8, [sp, #1868]
	b	LBB0_235
LBB0_225:
	b	LBB0_226
LBB0_226:
	ldr	w8, [sp, #1864]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1860]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_228
; %bb.227:
	ldr	w8, [sp, #1860]
	str	w8, [sp, #1868]
	b	LBB0_235
LBB0_228:
	ldr	w8, [sp, #1860]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1864]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_230
; %bb.229:
	ldr	w8, [sp, #1864]
	str	w8, [sp, #1868]
	b	LBB0_235
LBB0_230:
	ldr	w8, [sp, #1864]
	ldr	w9, [sp, #1860]
	cmp	w8, w9
	b.hs	LBB0_232
; %bb.231:
	ldr	w8, [sp, #1864]
	b	LBB0_233
LBB0_232:
	ldr	w8, [sp, #1860]
LBB0_233:
	str	w8, [sp, #1868]
	b	LBB0_235
LBB0_234:
	ldr	w8, [sp, #1860]
	str	w8, [sp, #1868]
LBB0_235:                               ; %propagateFloat32NaN.exit61
	ldr	w8, [sp, #1868]
	str	w8, [sp, #1660]
	b	LBB0_321
LBB0_236:
	ldr	w8, [sp, #1648]
	str	w8, [sp, #1840]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1836]
	str	wzr, [sp, #1832]
	ldr	w8, [sp, #1840]
	ldr	w9, [sp, #1836]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1832]
	add	w8, w8, w9
	str	w8, [sp, #1660]
	b	LBB0_321
LBB0_237:
	ldr	w8, [sp, #1644]
	cbnz	w8, LBB0_239
; %bb.238:
	ldr	w8, [sp, #1620]
	add	w8, w8, #1
	str	w8, [sp, #1620]
	b	LBB0_240
LBB0_239:
	ldr	w8, [sp, #1632]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1632]
LBB0_240:
	ldr	w8, [sp, #1632]
	ldr	w9, [sp, #1620]
	neg	w9, w9
	str	w8, [sp, #1828]
	str	w9, [sp, #1824]
	add	x8, sp, #1632
	str	x8, [sp, #1816]
	ldr	w8, [sp, #1824]
	cbnz	w8, LBB0_242
; %bb.241:
	ldr	w8, [sp, #1828]
	str	w8, [sp, #1812]
	b	LBB0_246
LBB0_242:
	ldr	w8, [sp, #1824]
	cmp	w8, #32
	b.ge	LBB0_244
; %bb.243:
	ldr	w8, [sp, #1828]
	ldr	w9, [sp, #1824]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1828]
	ldr	w10, [sp, #1824]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1812]
	b	LBB0_245
LBB0_244:
	ldr	w8, [sp, #1828]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1812]
LBB0_245:
	b	LBB0_246
LBB0_246:                               ; %shift32RightJamming.exit60
	ldr	w8, [sp, #1812]
	ldr	x9, [sp, #1816]
	str	w8, [x9]
	ldr	w8, [sp, #1640]
	str	w8, [sp, #1636]
	b	LBB0_280
LBB0_247:
	ldr	w8, [sp, #1644]
	cmp	w8, #255
	b.ne	LBB0_277
; %bb.248:
	ldr	w8, [sp, #1632]
	ldr	w9, [sp, #1628]
	orr	w8, w8, w9
	cbz	w8, LBB0_276
; %bb.249:
	ldr	w8, [sp, #1656]
	ldr	w9, [sp, #1652]
	str	w8, [sp, #1784]
	str	w9, [sp, #1780]
	ldr	w8, [sp, #1784]
	str	w8, [sp, #1808]
	ldr	w8, [sp, #1808]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1776]
	ldr	w8, [sp, #1784]
	str	w8, [sp, #1804]
	ldr	w8, [sp, #1804]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_251
; %bb.250:
	ldr	w8, [sp, #1804]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_251:                               ; %float32_is_signaling_nan.exit59
	and	w8, w8, #0x1
	str	w8, [sp, #1772]
	ldr	w8, [sp, #1780]
	str	w8, [sp, #1800]
	ldr	w8, [sp, #1800]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1768]
	ldr	w8, [sp, #1780]
	str	w8, [sp, #1796]
	ldr	w8, [sp, #1796]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_253
; %bb.252:
	ldr	w8, [sp, #1796]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_253:                               ; %float32_is_signaling_nan.exit58
	and	w8, w8, #0x1
	str	w8, [sp, #1764]
	ldr	w8, [sp, #1784]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1784]
	ldr	w8, [sp, #1780]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1780]
	ldr	w8, [sp, #1772]
	ldr	w9, [sp, #1764]
	orr	w8, w8, w9
	cbz	w8, LBB0_255
; %bb.254:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1792]
	ldr	w8, [sp, #1792]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_255:
	ldr	w8, [sp, #1772]
	cbz	w8, LBB0_262
; %bb.256:
	ldr	w8, [sp, #1764]
	cbz	w8, LBB0_258
; %bb.257:
	b	LBB0_266
LBB0_258:
	ldr	w8, [sp, #1768]
	cbz	w8, LBB0_260
; %bb.259:
	ldr	w8, [sp, #1780]
	b	LBB0_261
LBB0_260:
	ldr	w8, [sp, #1784]
LBB0_261:
	str	w8, [sp, #1788]
	b	LBB0_275
LBB0_262:
	ldr	w8, [sp, #1776]
	cbz	w8, LBB0_274
; %bb.263:
	ldr	w8, [sp, #1764]
	ldr	w9, [sp, #1768]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_265
; %bb.264:
	ldr	w8, [sp, #1784]
	str	w8, [sp, #1788]
	b	LBB0_275
LBB0_265:
	b	LBB0_266
LBB0_266:
	ldr	w8, [sp, #1784]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1780]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_268
; %bb.267:
	ldr	w8, [sp, #1780]
	str	w8, [sp, #1788]
	b	LBB0_275
LBB0_268:
	ldr	w8, [sp, #1780]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1784]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_270
; %bb.269:
	ldr	w8, [sp, #1784]
	str	w8, [sp, #1788]
	b	LBB0_275
LBB0_270:
	ldr	w8, [sp, #1784]
	ldr	w9, [sp, #1780]
	cmp	w8, w9
	b.hs	LBB0_272
; %bb.271:
	ldr	w8, [sp, #1784]
	b	LBB0_273
LBB0_272:
	ldr	w8, [sp, #1780]
LBB0_273:
	str	w8, [sp, #1788]
	b	LBB0_275
LBB0_274:
	ldr	w8, [sp, #1780]
	str	w8, [sp, #1788]
LBB0_275:                               ; %propagateFloat32NaN.exit57
	ldr	w8, [sp, #1788]
	str	w8, [sp, #1660]
	b	LBB0_321
LBB0_276:
	ldr	w8, [sp, #1656]
	str	w8, [sp, #1660]
	b	LBB0_321
LBB0_277:
	ldr	w8, [sp, #1644]
	cbnz	w8, LBB0_279
; %bb.278:
	ldr	w8, [sp, #1648]
	ldr	w9, [sp, #1632]
	ldr	w10, [sp, #1628]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #1760]
	str	wzr, [sp, #1756]
	str	w9, [sp, #1752]
	ldr	w8, [sp, #1760]
	ldr	w9, [sp, #1756]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1752]
	add	w8, w8, w9
	str	w8, [sp, #1660]
	b	LBB0_321
LBB0_279:
	ldr	w8, [sp, #1632]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #1628]
	add	w8, w8, w9
	str	w8, [sp, #1624]
	ldr	w8, [sp, #1644]
	str	w8, [sp, #1636]
	b	LBB0_283
LBB0_280:
	ldr	w8, [sp, #1632]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1632]
	ldr	w8, [sp, #1632]
	ldr	w9, [sp, #1628]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #1624]
	ldr	w8, [sp, #1636]
	sub	w8, w8, #1
	str	w8, [sp, #1636]
	ldr	w8, [sp, #1624]
	tbz	w8, #31, LBB0_282
; %bb.281:
	ldr	w8, [sp, #1632]
	ldr	w9, [sp, #1628]
	add	w8, w8, w9
	str	w8, [sp, #1624]
	ldr	w8, [sp, #1636]
	add	w8, w8, #1
	str	w8, [sp, #1636]
LBB0_282:
	b	LBB0_283
LBB0_283:
	ldr	w8, [sp, #1648]
	ldr	w9, [sp, #1636]
	ldr	w10, [sp, #1624]
	str	w8, [sp, #1692]
	str	w9, [sp, #1688]
	str	w10, [sp, #1684]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1680]
	ldr	w8, [sp, #1680]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1676]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1672]
	ldr	w8, [sp, #1676]
	cbnz	w8, LBB0_295
; %bb.284:
	ldr	w8, [sp, #1680]
	cmp	w8, #1
	b.ne	LBB0_286
; %bb.285:
	str	wzr, [sp, #1672]
	b	LBB0_294
LBB0_286:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1672]
	ldr	w8, [sp, #1692]
	cbz	w8, LBB0_290
; %bb.287:
	ldr	w8, [sp, #1680]
	cmp	w8, #3
	b.ne	LBB0_289
; %bb.288:
	str	wzr, [sp, #1672]
LBB0_289:
	b	LBB0_293
LBB0_290:
	ldr	w8, [sp, #1680]
	cmp	w8, #2
	b.ne	LBB0_292
; %bb.291:
	str	wzr, [sp, #1672]
LBB0_292:
	b	LBB0_293
LBB0_293:
	b	LBB0_294
LBB0_294:
	b	LBB0_295
LBB0_295:
	ldr	w8, [sp, #1684]
	and	w8, w8, #0x7f
	str	w8, [sp, #1668]
	ldr	w8, [sp, #1688]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_315
; %bb.296:
	ldr	w8, [sp, #1688]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_299
; %bb.297:
	ldr	w8, [sp, #1688]
	cmp	w8, #253
	b.ne	LBB0_300
; %bb.298:
	ldr	w8, [sp, #1684]
	ldr	w9, [sp, #1672]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_300
LBB0_299:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1748]
	ldr	w8, [sp, #1748]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1692]
	str	w8, [sp, #1744]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1740]
	str	wzr, [sp, #1736]
	ldr	w8, [sp, #1744]
	ldr	w9, [sp, #1740]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1736]
	add	w8, w8, w9
	ldr	w9, [sp, #1672]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1696]
	b	LBB0_320
LBB0_300:
	ldr	w8, [sp, #1688]
	tbz	w8, #31, LBB0_314
; %bb.301:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_304
; %bb.302:
	ldr	w9, [sp, #1688]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_304
; %bb.303:
	ldr	w8, [sp, #1684]
	ldr	w9, [sp, #1672]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_304:
	and	w8, w8, #0x1
	str	w8, [sp, #1664]
	ldr	w8, [sp, #1684]
	ldr	w9, [sp, #1688]
	neg	w9, w9
	str	w8, [sp, #1732]
	str	w9, [sp, #1728]
	add	x8, sp, #1684
	str	x8, [sp, #1720]
	ldr	w8, [sp, #1728]
	cbnz	w8, LBB0_306
; %bb.305:
	ldr	w8, [sp, #1732]
	str	w8, [sp, #1716]
	b	LBB0_310
LBB0_306:
	ldr	w8, [sp, #1728]
	cmp	w8, #32
	b.ge	LBB0_308
; %bb.307:
	ldr	w8, [sp, #1732]
	ldr	w9, [sp, #1728]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1732]
	ldr	w10, [sp, #1728]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1716]
	b	LBB0_309
LBB0_308:
	ldr	w8, [sp, #1732]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1716]
LBB0_309:
	b	LBB0_310
LBB0_310:                               ; %shift32RightJamming.exit56
	ldr	w8, [sp, #1716]
	ldr	x9, [sp, #1720]
	str	w8, [x9]
	str	wzr, [sp, #1688]
	ldr	w8, [sp, #1684]
	and	w8, w8, #0x7f
	str	w8, [sp, #1668]
	ldr	w8, [sp, #1664]
	cbz	w8, LBB0_313
; %bb.311:
	ldr	w8, [sp, #1668]
	cbz	w8, LBB0_313
; %bb.312:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1712]
	ldr	w8, [sp, #1712]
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
	ldr	w8, [sp, #1668]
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
	ldr	w8, [sp, #1684]
	ldr	w9, [sp, #1672]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1684]
	ldr	w8, [sp, #1668]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1676]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1684]
	and	w8, w9, w8
	str	w8, [sp, #1684]
	ldr	w8, [sp, #1684]
	cbnz	w8, LBB0_319
; %bb.318:
	str	wzr, [sp, #1688]
LBB0_319:
	ldr	w8, [sp, #1692]
	ldr	w9, [sp, #1688]
	ldr	w10, [sp, #1684]
	str	w8, [sp, #1708]
	str	w9, [sp, #1704]
	str	w10, [sp, #1700]
	ldr	w8, [sp, #1708]
	ldr	w9, [sp, #1704]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1700]
	add	w8, w8, w9
	str	w8, [sp, #1696]
LBB0_320:                               ; %roundAndPackFloat32.exit55
	ldr	w8, [sp, #1696]
	str	w8, [sp, #1660]
LBB0_321:                               ; %addFloat32Sigs.exit54
	ldr	w8, [sp, #1660]
	str	w8, [sp, #1616]
LBB0_322:                               ; %float32_sub.exit53
	ldr	w8, [sp, #1616]
	fmov	s0, w8
	str	s0, [sp, #20]
	ldr	x8, [sp, #8]
	ldr	s0, [x8, #4]
	ldr	x8, [sp]
	ldr	s1, [x8, #4]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #828]
	str	w9, [sp, #824]
	ldr	w8, [sp, #828]
	str	w8, [sp, #1596]
	ldr	w8, [sp, #1596]
	lsr	w8, w8, #31
	str	w8, [sp, #820]
	ldr	w8, [sp, #824]
	str	w8, [sp, #1592]
	ldr	w8, [sp, #1592]
	lsr	w8, w8, #31
	str	w8, [sp, #816]
	ldr	w8, [sp, #820]
	ldr	w9, [sp, #816]
	cmp	w8, w9
	b.ne	LBB0_487
; %bb.323:
	ldr	w8, [sp, #828]
	ldr	w9, [sp, #824]
	ldr	w10, [sp, #820]
	str	w8, [sp, #1232]
	str	w9, [sp, #1228]
	str	w10, [sp, #1224]
	ldr	w8, [sp, #1232]
	str	w8, [sp, #1588]
	ldr	w8, [sp, #1588]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1208]
	ldr	w8, [sp, #1232]
	str	w8, [sp, #1584]
	ldr	w8, [sp, #1584]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1220]
	ldr	w8, [sp, #1228]
	str	w8, [sp, #1580]
	ldr	w8, [sp, #1580]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1204]
	ldr	w8, [sp, #1228]
	str	w8, [sp, #1576]
	ldr	w8, [sp, #1576]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1216]
	ldr	w8, [sp, #1220]
	ldr	w9, [sp, #1216]
	sub	w8, w8, w9
	str	w8, [sp, #1196]
	ldr	w8, [sp, #1208]
	lsl	w8, w8, #7
	str	w8, [sp, #1208]
	ldr	w8, [sp, #1204]
	lsl	w8, w8, #7
	str	w8, [sp, #1204]
	ldr	w8, [sp, #1196]
	cmp	wzr, w8
	b.ge	LBB0_325
; %bb.324:
	ldr	w8, [sp, #1220]
	cmp	w8, #255
	b.eq	LBB0_404
	b	LBB0_433
LBB0_325:
	ldr	w8, [sp, #1196]
	tbz	w8, #31, LBB0_327
; %bb.326:
	ldr	w8, [sp, #1216]
	cmp	w8, #255
	b.eq	LBB0_364
	b	LBB0_393
LBB0_327:
	ldr	w8, [sp, #1220]
	cmp	w8, #255
	b.ne	LBB0_357
; %bb.328:
	ldr	w8, [sp, #1208]
	ldr	w9, [sp, #1204]
	orr	w8, w8, w9
	cbz	w8, LBB0_356
; %bb.329:
	ldr	w8, [sp, #1232]
	ldr	w9, [sp, #1228]
	str	w8, [sp, #1548]
	str	w9, [sp, #1544]
	ldr	w8, [sp, #1548]
	str	w8, [sp, #1572]
	ldr	w8, [sp, #1572]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1540]
	ldr	w8, [sp, #1548]
	str	w8, [sp, #1568]
	ldr	w8, [sp, #1568]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_331
; %bb.330:
	ldr	w8, [sp, #1568]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_331:                               ; %float32_is_signaling_nan.exit52
	and	w8, w8, #0x1
	str	w8, [sp, #1536]
	ldr	w8, [sp, #1544]
	str	w8, [sp, #1564]
	ldr	w8, [sp, #1564]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1532]
	ldr	w8, [sp, #1544]
	str	w8, [sp, #1560]
	ldr	w8, [sp, #1560]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_333
; %bb.332:
	ldr	w8, [sp, #1560]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_333:                               ; %float32_is_signaling_nan.exit51
	and	w8, w8, #0x1
	str	w8, [sp, #1528]
	ldr	w8, [sp, #1548]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1548]
	ldr	w8, [sp, #1544]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1544]
	ldr	w8, [sp, #1536]
	ldr	w9, [sp, #1528]
	orr	w8, w8, w9
	cbz	w8, LBB0_335
; %bb.334:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1556]
	ldr	w8, [sp, #1556]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_335:
	ldr	w8, [sp, #1536]
	cbz	w8, LBB0_342
; %bb.336:
	ldr	w8, [sp, #1528]
	cbz	w8, LBB0_338
; %bb.337:
	b	LBB0_346
LBB0_338:
	ldr	w8, [sp, #1532]
	cbz	w8, LBB0_340
; %bb.339:
	ldr	w8, [sp, #1544]
	b	LBB0_341
LBB0_340:
	ldr	w8, [sp, #1548]
LBB0_341:
	str	w8, [sp, #1552]
	b	LBB0_355
LBB0_342:
	ldr	w8, [sp, #1540]
	cbz	w8, LBB0_354
; %bb.343:
	ldr	w8, [sp, #1528]
	ldr	w9, [sp, #1532]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_345
; %bb.344:
	ldr	w8, [sp, #1548]
	str	w8, [sp, #1552]
	b	LBB0_355
LBB0_345:
	b	LBB0_346
LBB0_346:
	ldr	w8, [sp, #1548]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1544]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_348
; %bb.347:
	ldr	w8, [sp, #1544]
	str	w8, [sp, #1552]
	b	LBB0_355
LBB0_348:
	ldr	w8, [sp, #1544]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1548]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_350
; %bb.349:
	ldr	w8, [sp, #1548]
	str	w8, [sp, #1552]
	b	LBB0_355
LBB0_350:
	ldr	w8, [sp, #1548]
	ldr	w9, [sp, #1544]
	cmp	w8, w9
	b.hs	LBB0_352
; %bb.351:
	ldr	w8, [sp, #1548]
	b	LBB0_353
LBB0_352:
	ldr	w8, [sp, #1544]
LBB0_353:
	str	w8, [sp, #1552]
	b	LBB0_355
LBB0_354:
	ldr	w8, [sp, #1544]
	str	w8, [sp, #1552]
LBB0_355:                               ; %propagateFloat32NaN.exit50
	ldr	w8, [sp, #1552]
	str	w8, [sp, #1236]
	b	LBB0_486
LBB0_356:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1524]
	ldr	w8, [sp, #1524]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #1236]
	b	LBB0_486
LBB0_357:
	ldr	w8, [sp, #1220]
	cbnz	w8, LBB0_359
; %bb.358:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #1220]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #1216]
LBB0_359:
	ldr	w8, [sp, #1204]
	ldr	w9, [sp, #1208]
	cmp	w8, w9
	b.hs	LBB0_361
; %bb.360:
	b	LBB0_443
LBB0_361:
	ldr	w8, [sp, #1208]
	ldr	w9, [sp, #1204]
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
	str	w8, [sp, #1520]
	str	wzr, [sp, #1516]
	str	wzr, [sp, #1512]
	ldr	w8, [sp, #1520]
	ldr	w9, [sp, #1516]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1512]
	add	w8, w8, w9
	str	w8, [sp, #1236]
	b	LBB0_486
LBB0_364:
	ldr	w8, [sp, #1204]
	cbz	w8, LBB0_392
; %bb.365:
	ldr	w8, [sp, #1232]
	ldr	w9, [sp, #1228]
	str	w8, [sp, #1484]
	str	w9, [sp, #1480]
	ldr	w8, [sp, #1484]
	str	w8, [sp, #1508]
	ldr	w8, [sp, #1508]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1476]
	ldr	w8, [sp, #1484]
	str	w8, [sp, #1504]
	ldr	w8, [sp, #1504]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_367
; %bb.366:
	ldr	w8, [sp, #1504]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_367:                               ; %float32_is_signaling_nan.exit49
	and	w8, w8, #0x1
	str	w8, [sp, #1472]
	ldr	w8, [sp, #1480]
	str	w8, [sp, #1500]
	ldr	w8, [sp, #1500]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1468]
	ldr	w8, [sp, #1480]
	str	w8, [sp, #1496]
	ldr	w8, [sp, #1496]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_369
; %bb.368:
	ldr	w8, [sp, #1496]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_369:                               ; %float32_is_signaling_nan.exit48
	and	w8, w8, #0x1
	str	w8, [sp, #1464]
	ldr	w8, [sp, #1484]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1484]
	ldr	w8, [sp, #1480]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1480]
	ldr	w8, [sp, #1472]
	ldr	w9, [sp, #1464]
	orr	w8, w8, w9
	cbz	w8, LBB0_371
; %bb.370:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1492]
	ldr	w8, [sp, #1492]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_371:
	ldr	w8, [sp, #1472]
	cbz	w8, LBB0_378
; %bb.372:
	ldr	w8, [sp, #1464]
	cbz	w8, LBB0_374
; %bb.373:
	b	LBB0_382
LBB0_374:
	ldr	w8, [sp, #1468]
	cbz	w8, LBB0_376
; %bb.375:
	ldr	w8, [sp, #1480]
	b	LBB0_377
LBB0_376:
	ldr	w8, [sp, #1484]
LBB0_377:
	str	w8, [sp, #1488]
	b	LBB0_391
LBB0_378:
	ldr	w8, [sp, #1476]
	cbz	w8, LBB0_390
; %bb.379:
	ldr	w8, [sp, #1464]
	ldr	w9, [sp, #1468]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_381
; %bb.380:
	ldr	w8, [sp, #1484]
	str	w8, [sp, #1488]
	b	LBB0_391
LBB0_381:
	b	LBB0_382
LBB0_382:
	ldr	w8, [sp, #1484]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1480]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_384
; %bb.383:
	ldr	w8, [sp, #1480]
	str	w8, [sp, #1488]
	b	LBB0_391
LBB0_384:
	ldr	w8, [sp, #1480]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1484]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_386
; %bb.385:
	ldr	w8, [sp, #1484]
	str	w8, [sp, #1488]
	b	LBB0_391
LBB0_386:
	ldr	w8, [sp, #1484]
	ldr	w9, [sp, #1480]
	cmp	w8, w9
	b.hs	LBB0_388
; %bb.387:
	ldr	w8, [sp, #1484]
	b	LBB0_389
LBB0_388:
	ldr	w8, [sp, #1480]
LBB0_389:
	str	w8, [sp, #1488]
	b	LBB0_391
LBB0_390:
	ldr	w8, [sp, #1480]
	str	w8, [sp, #1488]
LBB0_391:                               ; %propagateFloat32NaN.exit47
	ldr	w8, [sp, #1488]
	str	w8, [sp, #1236]
	b	LBB0_486
LBB0_392:
	ldr	w8, [sp, #1224]
	eor	w8, w8, #0x1
	str	w8, [sp, #1460]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1456]
	str	wzr, [sp, #1452]
	ldr	w8, [sp, #1460]
	ldr	w9, [sp, #1456]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1452]
	add	w8, w8, w9
	str	w8, [sp, #1236]
	b	LBB0_486
LBB0_393:
	ldr	w8, [sp, #1220]
	cbnz	w8, LBB0_395
; %bb.394:
	ldr	w8, [sp, #1196]
	add	w8, w8, #1
	str	w8, [sp, #1196]
	b	LBB0_396
LBB0_395:
	ldr	w8, [sp, #1208]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1208]
LBB0_396:
	ldr	w8, [sp, #1208]
	ldr	w9, [sp, #1196]
	neg	w9, w9
	str	w8, [sp, #1448]
	str	w9, [sp, #1444]
	add	x8, sp, #1208
	str	x8, [sp, #1432]
	ldr	w8, [sp, #1444]
	cbnz	w8, LBB0_398
; %bb.397:
	ldr	w8, [sp, #1448]
	str	w8, [sp, #1428]
	b	LBB0_402
LBB0_398:
	ldr	w8, [sp, #1444]
	cmp	w8, #32
	b.ge	LBB0_400
; %bb.399:
	ldr	w8, [sp, #1448]
	ldr	w9, [sp, #1444]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1448]
	ldr	w10, [sp, #1444]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1428]
	b	LBB0_401
LBB0_400:
	ldr	w8, [sp, #1448]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1428]
LBB0_401:
	b	LBB0_402
LBB0_402:                               ; %shift32RightJamming.exit46
	ldr	w8, [sp, #1428]
	ldr	x9, [sp, #1432]
	str	w8, [x9]
	ldr	w8, [sp, #1204]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1204]
LBB0_403:
	ldr	w8, [sp, #1204]
	ldr	w9, [sp, #1208]
	sub	w8, w8, w9
	str	w8, [sp, #1200]
	ldr	w8, [sp, #1216]
	str	w8, [sp, #1212]
	ldr	w8, [sp, #1224]
	eor	w8, w8, #0x1
	str	w8, [sp, #1224]
	b	LBB0_444
LBB0_404:
	ldr	w8, [sp, #1208]
	cbz	w8, LBB0_432
; %bb.405:
	ldr	w8, [sp, #1232]
	ldr	w9, [sp, #1228]
	str	w8, [sp, #1400]
	str	w9, [sp, #1396]
	ldr	w8, [sp, #1400]
	str	w8, [sp, #1424]
	ldr	w8, [sp, #1424]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1392]
	ldr	w8, [sp, #1400]
	str	w8, [sp, #1420]
	ldr	w8, [sp, #1420]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_407
; %bb.406:
	ldr	w8, [sp, #1420]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_407:                               ; %float32_is_signaling_nan.exit45
	and	w8, w8, #0x1
	str	w8, [sp, #1388]
	ldr	w8, [sp, #1396]
	str	w8, [sp, #1416]
	ldr	w8, [sp, #1416]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1384]
	ldr	w8, [sp, #1396]
	str	w8, [sp, #1412]
	ldr	w8, [sp, #1412]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_409
; %bb.408:
	ldr	w8, [sp, #1412]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_409:                               ; %float32_is_signaling_nan.exit44
	and	w8, w8, #0x1
	str	w8, [sp, #1380]
	ldr	w8, [sp, #1400]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1400]
	ldr	w8, [sp, #1396]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1396]
	ldr	w8, [sp, #1388]
	ldr	w9, [sp, #1380]
	orr	w8, w8, w9
	cbz	w8, LBB0_411
; %bb.410:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1408]
	ldr	w8, [sp, #1408]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_411:
	ldr	w8, [sp, #1388]
	cbz	w8, LBB0_418
; %bb.412:
	ldr	w8, [sp, #1380]
	cbz	w8, LBB0_414
; %bb.413:
	b	LBB0_422
LBB0_414:
	ldr	w8, [sp, #1384]
	cbz	w8, LBB0_416
; %bb.415:
	ldr	w8, [sp, #1396]
	b	LBB0_417
LBB0_416:
	ldr	w8, [sp, #1400]
LBB0_417:
	str	w8, [sp, #1404]
	b	LBB0_431
LBB0_418:
	ldr	w8, [sp, #1392]
	cbz	w8, LBB0_430
; %bb.419:
	ldr	w8, [sp, #1380]
	ldr	w9, [sp, #1384]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_421
; %bb.420:
	ldr	w8, [sp, #1400]
	str	w8, [sp, #1404]
	b	LBB0_431
LBB0_421:
	b	LBB0_422
LBB0_422:
	ldr	w8, [sp, #1400]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1396]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_424
; %bb.423:
	ldr	w8, [sp, #1396]
	str	w8, [sp, #1404]
	b	LBB0_431
LBB0_424:
	ldr	w8, [sp, #1396]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1400]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_426
; %bb.425:
	ldr	w8, [sp, #1400]
	str	w8, [sp, #1404]
	b	LBB0_431
LBB0_426:
	ldr	w8, [sp, #1400]
	ldr	w9, [sp, #1396]
	cmp	w8, w9
	b.hs	LBB0_428
; %bb.427:
	ldr	w8, [sp, #1400]
	b	LBB0_429
LBB0_428:
	ldr	w8, [sp, #1396]
LBB0_429:
	str	w8, [sp, #1404]
	b	LBB0_431
LBB0_430:
	ldr	w8, [sp, #1396]
	str	w8, [sp, #1404]
LBB0_431:                               ; %propagateFloat32NaN.exit43
	ldr	w8, [sp, #1404]
	str	w8, [sp, #1236]
	b	LBB0_486
LBB0_432:
	ldr	w8, [sp, #1232]
	str	w8, [sp, #1236]
	b	LBB0_486
LBB0_433:
	ldr	w8, [sp, #1216]
	cbnz	w8, LBB0_435
; %bb.434:
	ldr	w8, [sp, #1196]
	sub	w8, w8, #1
	str	w8, [sp, #1196]
	b	LBB0_436
LBB0_435:
	ldr	w8, [sp, #1204]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1204]
LBB0_436:
	ldr	w8, [sp, #1204]
	ldr	w9, [sp, #1196]
	str	w8, [sp, #1376]
	str	w9, [sp, #1372]
	add	x8, sp, #1204
	str	x8, [sp, #1360]
	ldr	w8, [sp, #1372]
	cbnz	w8, LBB0_438
; %bb.437:
	ldr	w8, [sp, #1376]
	str	w8, [sp, #1356]
	b	LBB0_442
LBB0_438:
	ldr	w8, [sp, #1372]
	cmp	w8, #32
	b.ge	LBB0_440
; %bb.439:
	ldr	w8, [sp, #1376]
	ldr	w9, [sp, #1372]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1376]
	ldr	w10, [sp, #1372]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1356]
	b	LBB0_441
LBB0_440:
	ldr	w8, [sp, #1376]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1356]
LBB0_441:
	b	LBB0_442
LBB0_442:                               ; %shift32RightJamming.exit42
	ldr	w8, [sp, #1356]
	ldr	x9, [sp, #1360]
	str	w8, [x9]
	ldr	w8, [sp, #1208]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1208]
LBB0_443:
	ldr	w8, [sp, #1208]
	ldr	w9, [sp, #1204]
	sub	w8, w8, w9
	str	w8, [sp, #1200]
	ldr	w8, [sp, #1220]
	str	w8, [sp, #1212]
LBB0_444:
	ldr	w8, [sp, #1212]
	sub	w8, w8, #1
	str	w8, [sp, #1212]
	ldr	w8, [sp, #1224]
	ldr	w9, [sp, #1212]
	ldr	w10, [sp, #1200]
	str	w8, [sp, #1252]
	str	w9, [sp, #1248]
	str	w10, [sp, #1244]
	ldr	w8, [sp, #1244]
	str	w8, [sp, #1352]
	str	wzr, [sp, #1348]
	ldr	w8, [sp, #1352]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_446
; %bb.445:
	ldr	w8, [sp, #1348]
	add	w8, w8, #16
	str	w8, [sp, #1348]
	ldr	w8, [sp, #1352]
	lsl	w8, w8, #16
	str	w8, [sp, #1352]
LBB0_446:
	ldr	w8, [sp, #1352]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_448
; %bb.447:
	ldr	w8, [sp, #1348]
	add	w8, w8, #8
	str	w8, [sp, #1348]
	ldr	w8, [sp, #1352]
	lsl	w8, w8, #8
	str	w8, [sp, #1352]
LBB0_448:                               ; %countLeadingZeros32.exit41
	ldr	w8, [sp, #1352]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1348]
	add	w8, w9, w8
	str	w8, [sp, #1348]
	ldr	w8, [sp, #1348]
	sub	w8, w8, #1
	str	w8, [sp, #1240]
	ldr	w8, [sp, #1252]
	ldr	w9, [sp, #1248]
	ldr	w10, [sp, #1240]
	sub	w9, w9, w10
	ldr	w10, [sp, #1244]
	ldr	w11, [sp, #1240]
	lsl	w10, w10, w11
	str	w8, [sp, #1284]
	str	w9, [sp, #1280]
	str	w10, [sp, #1276]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1272]
	ldr	w8, [sp, #1272]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1268]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1264]
	ldr	w8, [sp, #1268]
	cbnz	w8, LBB0_460
; %bb.449:
	ldr	w8, [sp, #1272]
	cmp	w8, #1
	b.ne	LBB0_451
; %bb.450:
	str	wzr, [sp, #1264]
	b	LBB0_459
LBB0_451:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1264]
	ldr	w8, [sp, #1284]
	cbz	w8, LBB0_455
; %bb.452:
	ldr	w8, [sp, #1272]
	cmp	w8, #3
	b.ne	LBB0_454
; %bb.453:
	str	wzr, [sp, #1264]
LBB0_454:
	b	LBB0_458
LBB0_455:
	ldr	w8, [sp, #1272]
	cmp	w8, #2
	b.ne	LBB0_457
; %bb.456:
	str	wzr, [sp, #1264]
LBB0_457:
	b	LBB0_458
LBB0_458:
	b	LBB0_459
LBB0_459:
	b	LBB0_460
LBB0_460:
	ldr	w8, [sp, #1276]
	and	w8, w8, #0x7f
	str	w8, [sp, #1260]
	ldr	w8, [sp, #1280]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_480
; %bb.461:
	ldr	w8, [sp, #1280]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_464
; %bb.462:
	ldr	w8, [sp, #1280]
	cmp	w8, #253
	b.ne	LBB0_465
; %bb.463:
	ldr	w8, [sp, #1276]
	ldr	w9, [sp, #1264]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_465
LBB0_464:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1344]
	ldr	w8, [sp, #1344]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1284]
	str	w8, [sp, #1340]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1336]
	str	wzr, [sp, #1332]
	ldr	w8, [sp, #1340]
	ldr	w9, [sp, #1336]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1332]
	add	w8, w8, w9
	ldr	w9, [sp, #1264]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1288]
	b	LBB0_485
LBB0_465:
	ldr	w8, [sp, #1280]
	tbz	w8, #31, LBB0_479
; %bb.466:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_469
; %bb.467:
	ldr	w9, [sp, #1280]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_469
; %bb.468:
	ldr	w8, [sp, #1276]
	ldr	w9, [sp, #1264]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_469:
	and	w8, w8, #0x1
	str	w8, [sp, #1256]
	ldr	w8, [sp, #1276]
	ldr	w9, [sp, #1280]
	neg	w9, w9
	str	w8, [sp, #1328]
	str	w9, [sp, #1324]
	add	x8, sp, #1276
	str	x8, [sp, #1312]
	ldr	w8, [sp, #1324]
	cbnz	w8, LBB0_471
; %bb.470:
	ldr	w8, [sp, #1328]
	str	w8, [sp, #1308]
	b	LBB0_475
LBB0_471:
	ldr	w8, [sp, #1324]
	cmp	w8, #32
	b.ge	LBB0_473
; %bb.472:
	ldr	w8, [sp, #1328]
	ldr	w9, [sp, #1324]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1328]
	ldr	w10, [sp, #1324]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1308]
	b	LBB0_474
LBB0_473:
	ldr	w8, [sp, #1328]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1308]
LBB0_474:
	b	LBB0_475
LBB0_475:                               ; %shift32RightJamming.exit40
	ldr	w8, [sp, #1308]
	ldr	x9, [sp, #1312]
	str	w8, [x9]
	str	wzr, [sp, #1280]
	ldr	w8, [sp, #1276]
	and	w8, w8, #0x7f
	str	w8, [sp, #1260]
	ldr	w8, [sp, #1256]
	cbz	w8, LBB0_478
; %bb.476:
	ldr	w8, [sp, #1260]
	cbz	w8, LBB0_478
; %bb.477:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1304]
	ldr	w8, [sp, #1304]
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
	ldr	w8, [sp, #1260]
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
	ldr	w8, [sp, #1276]
	ldr	w9, [sp, #1264]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1276]
	ldr	w8, [sp, #1260]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1268]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1276]
	and	w8, w9, w8
	str	w8, [sp, #1276]
	ldr	w8, [sp, #1276]
	cbnz	w8, LBB0_484
; %bb.483:
	str	wzr, [sp, #1280]
LBB0_484:
	ldr	w8, [sp, #1284]
	ldr	w9, [sp, #1280]
	ldr	w10, [sp, #1276]
	str	w8, [sp, #1300]
	str	w9, [sp, #1296]
	str	w10, [sp, #1292]
	ldr	w8, [sp, #1300]
	ldr	w9, [sp, #1296]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1292]
	add	w8, w8, w9
	str	w8, [sp, #1288]
LBB0_485:                               ; %roundAndPackFloat32.exit39
	ldr	w8, [sp, #1288]
	str	w8, [sp, #1236]
LBB0_486:                               ; %subFloat32Sigs.exit38
	ldr	w8, [sp, #1236]
	str	w8, [sp, #832]
	b	LBB0_644
LBB0_487:
	ldr	w8, [sp, #828]
	ldr	w9, [sp, #824]
	ldr	w10, [sp, #820]
	str	w8, [sp, #872]
	str	w9, [sp, #868]
	str	w10, [sp, #864]
	ldr	w8, [sp, #872]
	str	w8, [sp, #1192]
	ldr	w8, [sp, #1192]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #848]
	ldr	w8, [sp, #872]
	str	w8, [sp, #1188]
	ldr	w8, [sp, #1188]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #860]
	ldr	w8, [sp, #868]
	str	w8, [sp, #1184]
	ldr	w8, [sp, #1184]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #844]
	ldr	w8, [sp, #868]
	str	w8, [sp, #1180]
	ldr	w8, [sp, #1180]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #856]
	ldr	w8, [sp, #860]
	ldr	w9, [sp, #856]
	sub	w8, w8, w9
	str	w8, [sp, #836]
	ldr	w8, [sp, #848]
	lsl	w8, w8, #6
	str	w8, [sp, #848]
	ldr	w8, [sp, #844]
	lsl	w8, w8, #6
	str	w8, [sp, #844]
	ldr	w8, [sp, #836]
	cmp	wzr, w8
	b.ge	LBB0_528
; %bb.488:
	ldr	w8, [sp, #860]
	cmp	w8, #255
	b.ne	LBB0_518
; %bb.489:
	ldr	w8, [sp, #848]
	cbz	w8, LBB0_517
; %bb.490:
	ldr	w8, [sp, #872]
	ldr	w9, [sp, #868]
	str	w8, [sp, #1152]
	str	w9, [sp, #1148]
	ldr	w8, [sp, #1152]
	str	w8, [sp, #1176]
	ldr	w8, [sp, #1176]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1144]
	ldr	w8, [sp, #1152]
	str	w8, [sp, #1172]
	ldr	w8, [sp, #1172]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_492
; %bb.491:
	ldr	w8, [sp, #1172]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_492:                               ; %float32_is_signaling_nan.exit37
	and	w8, w8, #0x1
	str	w8, [sp, #1140]
	ldr	w8, [sp, #1148]
	str	w8, [sp, #1168]
	ldr	w8, [sp, #1168]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1136]
	ldr	w8, [sp, #1148]
	str	w8, [sp, #1164]
	ldr	w8, [sp, #1164]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_494
; %bb.493:
	ldr	w8, [sp, #1164]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_494:                               ; %float32_is_signaling_nan.exit36
	and	w8, w8, #0x1
	str	w8, [sp, #1132]
	ldr	w8, [sp, #1152]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1152]
	ldr	w8, [sp, #1148]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1148]
	ldr	w8, [sp, #1140]
	ldr	w9, [sp, #1132]
	orr	w8, w8, w9
	cbz	w8, LBB0_496
; %bb.495:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1160]
	ldr	w8, [sp, #1160]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_496:
	ldr	w8, [sp, #1140]
	cbz	w8, LBB0_503
; %bb.497:
	ldr	w8, [sp, #1132]
	cbz	w8, LBB0_499
; %bb.498:
	b	LBB0_507
LBB0_499:
	ldr	w8, [sp, #1136]
	cbz	w8, LBB0_501
; %bb.500:
	ldr	w8, [sp, #1148]
	b	LBB0_502
LBB0_501:
	ldr	w8, [sp, #1152]
LBB0_502:
	str	w8, [sp, #1156]
	b	LBB0_516
LBB0_503:
	ldr	w8, [sp, #1144]
	cbz	w8, LBB0_515
; %bb.504:
	ldr	w8, [sp, #1132]
	ldr	w9, [sp, #1136]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_506
; %bb.505:
	ldr	w8, [sp, #1152]
	str	w8, [sp, #1156]
	b	LBB0_516
LBB0_506:
	b	LBB0_507
LBB0_507:
	ldr	w8, [sp, #1152]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1148]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_509
; %bb.508:
	ldr	w8, [sp, #1148]
	str	w8, [sp, #1156]
	b	LBB0_516
LBB0_509:
	ldr	w8, [sp, #1148]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1152]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_511
; %bb.510:
	ldr	w8, [sp, #1152]
	str	w8, [sp, #1156]
	b	LBB0_516
LBB0_511:
	ldr	w8, [sp, #1152]
	ldr	w9, [sp, #1148]
	cmp	w8, w9
	b.hs	LBB0_513
; %bb.512:
	ldr	w8, [sp, #1152]
	b	LBB0_514
LBB0_513:
	ldr	w8, [sp, #1148]
LBB0_514:
	str	w8, [sp, #1156]
	b	LBB0_516
LBB0_515:
	ldr	w8, [sp, #1148]
	str	w8, [sp, #1156]
LBB0_516:                               ; %propagateFloat32NaN.exit35
	ldr	w8, [sp, #1156]
	str	w8, [sp, #876]
	b	LBB0_643
LBB0_517:
	ldr	w8, [sp, #872]
	str	w8, [sp, #876]
	b	LBB0_643
LBB0_518:
	ldr	w8, [sp, #856]
	cbnz	w8, LBB0_520
; %bb.519:
	ldr	w8, [sp, #836]
	sub	w8, w8, #1
	str	w8, [sp, #836]
	b	LBB0_521
LBB0_520:
	ldr	w8, [sp, #844]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #844]
LBB0_521:
	ldr	w8, [sp, #844]
	ldr	w9, [sp, #836]
	str	w8, [sp, #1128]
	str	w9, [sp, #1124]
	add	x8, sp, #844
	str	x8, [sp, #1112]
	ldr	w8, [sp, #1124]
	cbnz	w8, LBB0_523
; %bb.522:
	ldr	w8, [sp, #1128]
	str	w8, [sp, #1108]
	b	LBB0_527
LBB0_523:
	ldr	w8, [sp, #1124]
	cmp	w8, #32
	b.ge	LBB0_525
; %bb.524:
	ldr	w8, [sp, #1128]
	ldr	w9, [sp, #1124]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1128]
	ldr	w10, [sp, #1124]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1108]
	b	LBB0_526
LBB0_525:
	ldr	w8, [sp, #1128]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1108]
LBB0_526:
	b	LBB0_527
LBB0_527:                               ; %shift32RightJamming.exit34
	ldr	w8, [sp, #1108]
	ldr	x9, [sp, #1112]
	str	w8, [x9]
	ldr	w8, [sp, #860]
	str	w8, [sp, #852]
	b	LBB0_602
LBB0_528:
	ldr	w8, [sp, #836]
	tbz	w8, #31, LBB0_569
; %bb.529:
	ldr	w8, [sp, #856]
	cmp	w8, #255
	b.ne	LBB0_559
; %bb.530:
	ldr	w8, [sp, #844]
	cbz	w8, LBB0_558
; %bb.531:
	ldr	w8, [sp, #872]
	ldr	w9, [sp, #868]
	str	w8, [sp, #1080]
	str	w9, [sp, #1076]
	ldr	w8, [sp, #1080]
	str	w8, [sp, #1104]
	ldr	w8, [sp, #1104]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1072]
	ldr	w8, [sp, #1080]
	str	w8, [sp, #1100]
	ldr	w8, [sp, #1100]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_533
; %bb.532:
	ldr	w8, [sp, #1100]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_533:                               ; %float32_is_signaling_nan.exit33
	and	w8, w8, #0x1
	str	w8, [sp, #1068]
	ldr	w8, [sp, #1076]
	str	w8, [sp, #1096]
	ldr	w8, [sp, #1096]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1064]
	ldr	w8, [sp, #1076]
	str	w8, [sp, #1092]
	ldr	w8, [sp, #1092]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_535
; %bb.534:
	ldr	w8, [sp, #1092]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_535:                               ; %float32_is_signaling_nan.exit32
	and	w8, w8, #0x1
	str	w8, [sp, #1060]
	ldr	w8, [sp, #1080]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1080]
	ldr	w8, [sp, #1076]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1076]
	ldr	w8, [sp, #1068]
	ldr	w9, [sp, #1060]
	orr	w8, w8, w9
	cbz	w8, LBB0_537
; %bb.536:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1088]
	ldr	w8, [sp, #1088]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_537:
	ldr	w8, [sp, #1068]
	cbz	w8, LBB0_544
; %bb.538:
	ldr	w8, [sp, #1060]
	cbz	w8, LBB0_540
; %bb.539:
	b	LBB0_548
LBB0_540:
	ldr	w8, [sp, #1064]
	cbz	w8, LBB0_542
; %bb.541:
	ldr	w8, [sp, #1076]
	b	LBB0_543
LBB0_542:
	ldr	w8, [sp, #1080]
LBB0_543:
	str	w8, [sp, #1084]
	b	LBB0_557
LBB0_544:
	ldr	w8, [sp, #1072]
	cbz	w8, LBB0_556
; %bb.545:
	ldr	w8, [sp, #1060]
	ldr	w9, [sp, #1064]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_547
; %bb.546:
	ldr	w8, [sp, #1080]
	str	w8, [sp, #1084]
	b	LBB0_557
LBB0_547:
	b	LBB0_548
LBB0_548:
	ldr	w8, [sp, #1080]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1076]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_550
; %bb.549:
	ldr	w8, [sp, #1076]
	str	w8, [sp, #1084]
	b	LBB0_557
LBB0_550:
	ldr	w8, [sp, #1076]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1080]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_552
; %bb.551:
	ldr	w8, [sp, #1080]
	str	w8, [sp, #1084]
	b	LBB0_557
LBB0_552:
	ldr	w8, [sp, #1080]
	ldr	w9, [sp, #1076]
	cmp	w8, w9
	b.hs	LBB0_554
; %bb.553:
	ldr	w8, [sp, #1080]
	b	LBB0_555
LBB0_554:
	ldr	w8, [sp, #1076]
LBB0_555:
	str	w8, [sp, #1084]
	b	LBB0_557
LBB0_556:
	ldr	w8, [sp, #1076]
	str	w8, [sp, #1084]
LBB0_557:                               ; %propagateFloat32NaN.exit31
	ldr	w8, [sp, #1084]
	str	w8, [sp, #876]
	b	LBB0_643
LBB0_558:
	ldr	w8, [sp, #864]
	str	w8, [sp, #1056]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1052]
	str	wzr, [sp, #1048]
	ldr	w8, [sp, #1056]
	ldr	w9, [sp, #1052]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1048]
	add	w8, w8, w9
	str	w8, [sp, #876]
	b	LBB0_643
LBB0_559:
	ldr	w8, [sp, #860]
	cbnz	w8, LBB0_561
; %bb.560:
	ldr	w8, [sp, #836]
	add	w8, w8, #1
	str	w8, [sp, #836]
	b	LBB0_562
LBB0_561:
	ldr	w8, [sp, #848]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #848]
LBB0_562:
	ldr	w8, [sp, #848]
	ldr	w9, [sp, #836]
	neg	w9, w9
	str	w8, [sp, #1044]
	str	w9, [sp, #1040]
	add	x8, sp, #848
	str	x8, [sp, #1032]
	ldr	w8, [sp, #1040]
	cbnz	w8, LBB0_564
; %bb.563:
	ldr	w8, [sp, #1044]
	str	w8, [sp, #1028]
	b	LBB0_568
LBB0_564:
	ldr	w8, [sp, #1040]
	cmp	w8, #32
	b.ge	LBB0_566
; %bb.565:
	ldr	w8, [sp, #1044]
	ldr	w9, [sp, #1040]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1044]
	ldr	w10, [sp, #1040]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1028]
	b	LBB0_567
LBB0_566:
	ldr	w8, [sp, #1044]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1028]
LBB0_567:
	b	LBB0_568
LBB0_568:                               ; %shift32RightJamming.exit30
	ldr	w8, [sp, #1028]
	ldr	x9, [sp, #1032]
	str	w8, [x9]
	ldr	w8, [sp, #856]
	str	w8, [sp, #852]
	b	LBB0_602
LBB0_569:
	ldr	w8, [sp, #860]
	cmp	w8, #255
	b.ne	LBB0_599
; %bb.570:
	ldr	w8, [sp, #848]
	ldr	w9, [sp, #844]
	orr	w8, w8, w9
	cbz	w8, LBB0_598
; %bb.571:
	ldr	w8, [sp, #872]
	ldr	w9, [sp, #868]
	str	w8, [sp, #1000]
	str	w9, [sp, #996]
	ldr	w8, [sp, #1000]
	str	w8, [sp, #1024]
	ldr	w8, [sp, #1024]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #992]
	ldr	w8, [sp, #1000]
	str	w8, [sp, #1020]
	ldr	w8, [sp, #1020]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_573
; %bb.572:
	ldr	w8, [sp, #1020]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_573:                               ; %float32_is_signaling_nan.exit29
	and	w8, w8, #0x1
	str	w8, [sp, #988]
	ldr	w8, [sp, #996]
	str	w8, [sp, #1016]
	ldr	w8, [sp, #1016]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #984]
	ldr	w8, [sp, #996]
	str	w8, [sp, #1012]
	ldr	w8, [sp, #1012]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_575
; %bb.574:
	ldr	w8, [sp, #1012]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_575:                               ; %float32_is_signaling_nan.exit28
	and	w8, w8, #0x1
	str	w8, [sp, #980]
	ldr	w8, [sp, #1000]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1000]
	ldr	w8, [sp, #996]
	orr	w8, w8, #0x400000
	str	w8, [sp, #996]
	ldr	w8, [sp, #988]
	ldr	w9, [sp, #980]
	orr	w8, w8, w9
	cbz	w8, LBB0_577
; %bb.576:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1008]
	ldr	w8, [sp, #1008]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_577:
	ldr	w8, [sp, #988]
	cbz	w8, LBB0_584
; %bb.578:
	ldr	w8, [sp, #980]
	cbz	w8, LBB0_580
; %bb.579:
	b	LBB0_588
LBB0_580:
	ldr	w8, [sp, #984]
	cbz	w8, LBB0_582
; %bb.581:
	ldr	w8, [sp, #996]
	b	LBB0_583
LBB0_582:
	ldr	w8, [sp, #1000]
LBB0_583:
	str	w8, [sp, #1004]
	b	LBB0_597
LBB0_584:
	ldr	w8, [sp, #992]
	cbz	w8, LBB0_596
; %bb.585:
	ldr	w8, [sp, #980]
	ldr	w9, [sp, #984]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_587
; %bb.586:
	ldr	w8, [sp, #1000]
	str	w8, [sp, #1004]
	b	LBB0_597
LBB0_587:
	b	LBB0_588
LBB0_588:
	ldr	w8, [sp, #1000]
	lsl	w8, w8, #1
	ldr	w9, [sp, #996]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_590
; %bb.589:
	ldr	w8, [sp, #996]
	str	w8, [sp, #1004]
	b	LBB0_597
LBB0_590:
	ldr	w8, [sp, #996]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1000]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_592
; %bb.591:
	ldr	w8, [sp, #1000]
	str	w8, [sp, #1004]
	b	LBB0_597
LBB0_592:
	ldr	w8, [sp, #1000]
	ldr	w9, [sp, #996]
	cmp	w8, w9
	b.hs	LBB0_594
; %bb.593:
	ldr	w8, [sp, #1000]
	b	LBB0_595
LBB0_594:
	ldr	w8, [sp, #996]
LBB0_595:
	str	w8, [sp, #1004]
	b	LBB0_597
LBB0_596:
	ldr	w8, [sp, #996]
	str	w8, [sp, #1004]
LBB0_597:                               ; %propagateFloat32NaN.exit27
	ldr	w8, [sp, #1004]
	str	w8, [sp, #876]
	b	LBB0_643
LBB0_598:
	ldr	w8, [sp, #872]
	str	w8, [sp, #876]
	b	LBB0_643
LBB0_599:
	ldr	w8, [sp, #860]
	cbnz	w8, LBB0_601
; %bb.600:
	ldr	w8, [sp, #864]
	ldr	w9, [sp, #848]
	ldr	w10, [sp, #844]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #976]
	str	wzr, [sp, #972]
	str	w9, [sp, #968]
	ldr	w8, [sp, #976]
	ldr	w9, [sp, #972]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #968]
	add	w8, w8, w9
	str	w8, [sp, #876]
	b	LBB0_643
LBB0_601:
	ldr	w8, [sp, #848]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #844]
	add	w8, w8, w9
	str	w8, [sp, #840]
	ldr	w8, [sp, #860]
	str	w8, [sp, #852]
	b	LBB0_605
LBB0_602:
	ldr	w8, [sp, #848]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #848]
	ldr	w8, [sp, #848]
	ldr	w9, [sp, #844]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #840]
	ldr	w8, [sp, #852]
	sub	w8, w8, #1
	str	w8, [sp, #852]
	ldr	w8, [sp, #840]
	tbz	w8, #31, LBB0_604
; %bb.603:
	ldr	w8, [sp, #848]
	ldr	w9, [sp, #844]
	add	w8, w8, w9
	str	w8, [sp, #840]
	ldr	w8, [sp, #852]
	add	w8, w8, #1
	str	w8, [sp, #852]
LBB0_604:
	b	LBB0_605
LBB0_605:
	ldr	w8, [sp, #864]
	ldr	w9, [sp, #852]
	ldr	w10, [sp, #840]
	str	w8, [sp, #908]
	str	w9, [sp, #904]
	str	w10, [sp, #900]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #896]
	ldr	w8, [sp, #896]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #892]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #888]
	ldr	w8, [sp, #892]
	cbnz	w8, LBB0_617
; %bb.606:
	ldr	w8, [sp, #896]
	cmp	w8, #1
	b.ne	LBB0_608
; %bb.607:
	str	wzr, [sp, #888]
	b	LBB0_616
LBB0_608:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #888]
	ldr	w8, [sp, #908]
	cbz	w8, LBB0_612
; %bb.609:
	ldr	w8, [sp, #896]
	cmp	w8, #3
	b.ne	LBB0_611
; %bb.610:
	str	wzr, [sp, #888]
LBB0_611:
	b	LBB0_615
LBB0_612:
	ldr	w8, [sp, #896]
	cmp	w8, #2
	b.ne	LBB0_614
; %bb.613:
	str	wzr, [sp, #888]
LBB0_614:
	b	LBB0_615
LBB0_615:
	b	LBB0_616
LBB0_616:
	b	LBB0_617
LBB0_617:
	ldr	w8, [sp, #900]
	and	w8, w8, #0x7f
	str	w8, [sp, #884]
	ldr	w8, [sp, #904]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_637
; %bb.618:
	ldr	w8, [sp, #904]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_621
; %bb.619:
	ldr	w8, [sp, #904]
	cmp	w8, #253
	b.ne	LBB0_622
; %bb.620:
	ldr	w8, [sp, #900]
	ldr	w9, [sp, #888]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_622
LBB0_621:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #964]
	ldr	w8, [sp, #964]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #908]
	str	w8, [sp, #960]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #956]
	str	wzr, [sp, #952]
	ldr	w8, [sp, #960]
	ldr	w9, [sp, #956]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #952]
	add	w8, w8, w9
	ldr	w9, [sp, #888]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #912]
	b	LBB0_642
LBB0_622:
	ldr	w8, [sp, #904]
	tbz	w8, #31, LBB0_636
; %bb.623:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_626
; %bb.624:
	ldr	w9, [sp, #904]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_626
; %bb.625:
	ldr	w8, [sp, #900]
	ldr	w9, [sp, #888]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_626:
	and	w8, w8, #0x1
	str	w8, [sp, #880]
	ldr	w8, [sp, #900]
	ldr	w9, [sp, #904]
	neg	w9, w9
	str	w8, [sp, #948]
	str	w9, [sp, #944]
	add	x8, sp, #900
	str	x8, [sp, #936]
	ldr	w8, [sp, #944]
	cbnz	w8, LBB0_628
; %bb.627:
	ldr	w8, [sp, #948]
	str	w8, [sp, #932]
	b	LBB0_632
LBB0_628:
	ldr	w8, [sp, #944]
	cmp	w8, #32
	b.ge	LBB0_630
; %bb.629:
	ldr	w8, [sp, #948]
	ldr	w9, [sp, #944]
	lsr	w8, w8, w9
	ldr	w9, [sp, #948]
	ldr	w10, [sp, #944]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #932]
	b	LBB0_631
LBB0_630:
	ldr	w8, [sp, #948]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #932]
LBB0_631:
	b	LBB0_632
LBB0_632:                               ; %shift32RightJamming.exit26
	ldr	w8, [sp, #932]
	ldr	x9, [sp, #936]
	str	w8, [x9]
	str	wzr, [sp, #904]
	ldr	w8, [sp, #900]
	and	w8, w8, #0x7f
	str	w8, [sp, #884]
	ldr	w8, [sp, #880]
	cbz	w8, LBB0_635
; %bb.633:
	ldr	w8, [sp, #884]
	cbz	w8, LBB0_635
; %bb.634:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #928]
	ldr	w8, [sp, #928]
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
	ldr	w8, [sp, #884]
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
	ldr	w8, [sp, #900]
	ldr	w9, [sp, #888]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #900]
	ldr	w8, [sp, #884]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #892]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #900]
	and	w8, w9, w8
	str	w8, [sp, #900]
	ldr	w8, [sp, #900]
	cbnz	w8, LBB0_641
; %bb.640:
	str	wzr, [sp, #904]
LBB0_641:
	ldr	w8, [sp, #908]
	ldr	w9, [sp, #904]
	ldr	w10, [sp, #900]
	str	w8, [sp, #924]
	str	w9, [sp, #920]
	str	w10, [sp, #916]
	ldr	w8, [sp, #924]
	ldr	w9, [sp, #920]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #916]
	add	w8, w8, w9
	str	w8, [sp, #912]
LBB0_642:                               ; %roundAndPackFloat32.exit25
	ldr	w8, [sp, #912]
	str	w8, [sp, #876]
LBB0_643:                               ; %addFloat32Sigs.exit24
	ldr	w8, [sp, #876]
	str	w8, [sp, #832]
LBB0_644:                               ; %float32_sub.exit23
	ldr	w8, [sp, #832]
	fmov	s0, w8
	str	s0, [sp, #24]
	ldr	x8, [sp, #8]
	ldr	s0, [x8, #8]
	ldr	x8, [sp]
	ldr	s1, [x8, #8]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #44]
	str	w9, [sp, #40]
	ldr	w8, [sp, #44]
	str	w8, [sp, #812]
	ldr	w8, [sp, #812]
	lsr	w8, w8, #31
	str	w8, [sp, #36]
	ldr	w8, [sp, #40]
	str	w8, [sp, #808]
	ldr	w8, [sp, #808]
	lsr	w8, w8, #31
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	cmp	w8, w9
	b.ne	LBB0_809
; %bb.645:
	ldr	w8, [sp, #44]
	ldr	w9, [sp, #40]
	ldr	w10, [sp, #36]
	str	w8, [sp, #448]
	str	w9, [sp, #444]
	str	w10, [sp, #440]
	ldr	w8, [sp, #448]
	str	w8, [sp, #804]
	ldr	w8, [sp, #804]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #424]
	ldr	w8, [sp, #448]
	str	w8, [sp, #800]
	ldr	w8, [sp, #800]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #436]
	ldr	w8, [sp, #444]
	str	w8, [sp, #796]
	ldr	w8, [sp, #796]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #420]
	ldr	w8, [sp, #444]
	str	w8, [sp, #792]
	ldr	w8, [sp, #792]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #432]
	ldr	w8, [sp, #436]
	ldr	w9, [sp, #432]
	sub	w8, w8, w9
	str	w8, [sp, #412]
	ldr	w8, [sp, #424]
	lsl	w8, w8, #7
	str	w8, [sp, #424]
	ldr	w8, [sp, #420]
	lsl	w8, w8, #7
	str	w8, [sp, #420]
	ldr	w8, [sp, #412]
	cmp	wzr, w8
	b.ge	LBB0_647
; %bb.646:
	ldr	w8, [sp, #436]
	cmp	w8, #255
	b.eq	LBB0_726
	b	LBB0_755
LBB0_647:
	ldr	w8, [sp, #412]
	tbz	w8, #31, LBB0_649
; %bb.648:
	ldr	w8, [sp, #432]
	cmp	w8, #255
	b.eq	LBB0_686
	b	LBB0_715
LBB0_649:
	ldr	w8, [sp, #436]
	cmp	w8, #255
	b.ne	LBB0_679
; %bb.650:
	ldr	w8, [sp, #424]
	ldr	w9, [sp, #420]
	orr	w8, w8, w9
	cbz	w8, LBB0_678
; %bb.651:
	ldr	w8, [sp, #448]
	ldr	w9, [sp, #444]
	str	w8, [sp, #764]
	str	w9, [sp, #760]
	ldr	w8, [sp, #764]
	str	w8, [sp, #788]
	ldr	w8, [sp, #788]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #756]
	ldr	w8, [sp, #764]
	str	w8, [sp, #784]
	ldr	w8, [sp, #784]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_653
; %bb.652:
	ldr	w8, [sp, #784]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_653:                               ; %float32_is_signaling_nan.exit22
	and	w8, w8, #0x1
	str	w8, [sp, #752]
	ldr	w8, [sp, #760]
	str	w8, [sp, #780]
	ldr	w8, [sp, #780]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #748]
	ldr	w8, [sp, #760]
	str	w8, [sp, #776]
	ldr	w8, [sp, #776]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_655
; %bb.654:
	ldr	w8, [sp, #776]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_655:                               ; %float32_is_signaling_nan.exit21
	and	w8, w8, #0x1
	str	w8, [sp, #744]
	ldr	w8, [sp, #764]
	orr	w8, w8, #0x400000
	str	w8, [sp, #764]
	ldr	w8, [sp, #760]
	orr	w8, w8, #0x400000
	str	w8, [sp, #760]
	ldr	w8, [sp, #752]
	ldr	w9, [sp, #744]
	orr	w8, w8, w9
	cbz	w8, LBB0_657
; %bb.656:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #772]
	ldr	w8, [sp, #772]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_657:
	ldr	w8, [sp, #752]
	cbz	w8, LBB0_664
; %bb.658:
	ldr	w8, [sp, #744]
	cbz	w8, LBB0_660
; %bb.659:
	b	LBB0_668
LBB0_660:
	ldr	w8, [sp, #748]
	cbz	w8, LBB0_662
; %bb.661:
	ldr	w8, [sp, #760]
	b	LBB0_663
LBB0_662:
	ldr	w8, [sp, #764]
LBB0_663:
	str	w8, [sp, #768]
	b	LBB0_677
LBB0_664:
	ldr	w8, [sp, #756]
	cbz	w8, LBB0_676
; %bb.665:
	ldr	w8, [sp, #744]
	ldr	w9, [sp, #748]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_667
; %bb.666:
	ldr	w8, [sp, #764]
	str	w8, [sp, #768]
	b	LBB0_677
LBB0_667:
	b	LBB0_668
LBB0_668:
	ldr	w8, [sp, #764]
	lsl	w8, w8, #1
	ldr	w9, [sp, #760]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_670
; %bb.669:
	ldr	w8, [sp, #760]
	str	w8, [sp, #768]
	b	LBB0_677
LBB0_670:
	ldr	w8, [sp, #760]
	lsl	w8, w8, #1
	ldr	w9, [sp, #764]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_672
; %bb.671:
	ldr	w8, [sp, #764]
	str	w8, [sp, #768]
	b	LBB0_677
LBB0_672:
	ldr	w8, [sp, #764]
	ldr	w9, [sp, #760]
	cmp	w8, w9
	b.hs	LBB0_674
; %bb.673:
	ldr	w8, [sp, #764]
	b	LBB0_675
LBB0_674:
	ldr	w8, [sp, #760]
LBB0_675:
	str	w8, [sp, #768]
	b	LBB0_677
LBB0_676:
	ldr	w8, [sp, #760]
	str	w8, [sp, #768]
LBB0_677:                               ; %propagateFloat32NaN.exit20
	ldr	w8, [sp, #768]
	str	w8, [sp, #452]
	b	LBB0_808
LBB0_678:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #740]
	ldr	w8, [sp, #740]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #452]
	b	LBB0_808
LBB0_679:
	ldr	w8, [sp, #436]
	cbnz	w8, LBB0_681
; %bb.680:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #436]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #432]
LBB0_681:
	ldr	w8, [sp, #420]
	ldr	w9, [sp, #424]
	cmp	w8, w9
	b.hs	LBB0_683
; %bb.682:
	b	LBB0_765
LBB0_683:
	ldr	w8, [sp, #424]
	ldr	w9, [sp, #420]
	cmp	w8, w9
	b.hs	LBB0_685
; %bb.684:
	b	LBB0_725
LBB0_685:
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #736]
	str	wzr, [sp, #732]
	str	wzr, [sp, #728]
	ldr	w8, [sp, #736]
	ldr	w9, [sp, #732]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #728]
	add	w8, w8, w9
	str	w8, [sp, #452]
	b	LBB0_808
LBB0_686:
	ldr	w8, [sp, #420]
	cbz	w8, LBB0_714
; %bb.687:
	ldr	w8, [sp, #448]
	ldr	w9, [sp, #444]
	str	w8, [sp, #700]
	str	w9, [sp, #696]
	ldr	w8, [sp, #700]
	str	w8, [sp, #724]
	ldr	w8, [sp, #724]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #692]
	ldr	w8, [sp, #700]
	str	w8, [sp, #720]
	ldr	w8, [sp, #720]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_689
; %bb.688:
	ldr	w8, [sp, #720]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_689:                               ; %float32_is_signaling_nan.exit19
	and	w8, w8, #0x1
	str	w8, [sp, #688]
	ldr	w8, [sp, #696]
	str	w8, [sp, #716]
	ldr	w8, [sp, #716]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #684]
	ldr	w8, [sp, #696]
	str	w8, [sp, #712]
	ldr	w8, [sp, #712]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_691
; %bb.690:
	ldr	w8, [sp, #712]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_691:                               ; %float32_is_signaling_nan.exit18
	and	w8, w8, #0x1
	str	w8, [sp, #680]
	ldr	w8, [sp, #700]
	orr	w8, w8, #0x400000
	str	w8, [sp, #700]
	ldr	w8, [sp, #696]
	orr	w8, w8, #0x400000
	str	w8, [sp, #696]
	ldr	w8, [sp, #688]
	ldr	w9, [sp, #680]
	orr	w8, w8, w9
	cbz	w8, LBB0_693
; %bb.692:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #708]
	ldr	w8, [sp, #708]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_693:
	ldr	w8, [sp, #688]
	cbz	w8, LBB0_700
; %bb.694:
	ldr	w8, [sp, #680]
	cbz	w8, LBB0_696
; %bb.695:
	b	LBB0_704
LBB0_696:
	ldr	w8, [sp, #684]
	cbz	w8, LBB0_698
; %bb.697:
	ldr	w8, [sp, #696]
	b	LBB0_699
LBB0_698:
	ldr	w8, [sp, #700]
LBB0_699:
	str	w8, [sp, #704]
	b	LBB0_713
LBB0_700:
	ldr	w8, [sp, #692]
	cbz	w8, LBB0_712
; %bb.701:
	ldr	w8, [sp, #680]
	ldr	w9, [sp, #684]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_703
; %bb.702:
	ldr	w8, [sp, #700]
	str	w8, [sp, #704]
	b	LBB0_713
LBB0_703:
	b	LBB0_704
LBB0_704:
	ldr	w8, [sp, #700]
	lsl	w8, w8, #1
	ldr	w9, [sp, #696]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_706
; %bb.705:
	ldr	w8, [sp, #696]
	str	w8, [sp, #704]
	b	LBB0_713
LBB0_706:
	ldr	w8, [sp, #696]
	lsl	w8, w8, #1
	ldr	w9, [sp, #700]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_708
; %bb.707:
	ldr	w8, [sp, #700]
	str	w8, [sp, #704]
	b	LBB0_713
LBB0_708:
	ldr	w8, [sp, #700]
	ldr	w9, [sp, #696]
	cmp	w8, w9
	b.hs	LBB0_710
; %bb.709:
	ldr	w8, [sp, #700]
	b	LBB0_711
LBB0_710:
	ldr	w8, [sp, #696]
LBB0_711:
	str	w8, [sp, #704]
	b	LBB0_713
LBB0_712:
	ldr	w8, [sp, #696]
	str	w8, [sp, #704]
LBB0_713:                               ; %propagateFloat32NaN.exit17
	ldr	w8, [sp, #704]
	str	w8, [sp, #452]
	b	LBB0_808
LBB0_714:
	ldr	w8, [sp, #440]
	eor	w8, w8, #0x1
	str	w8, [sp, #676]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #672]
	str	wzr, [sp, #668]
	ldr	w8, [sp, #676]
	ldr	w9, [sp, #672]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #668]
	add	w8, w8, w9
	str	w8, [sp, #452]
	b	LBB0_808
LBB0_715:
	ldr	w8, [sp, #436]
	cbnz	w8, LBB0_717
; %bb.716:
	ldr	w8, [sp, #412]
	add	w8, w8, #1
	str	w8, [sp, #412]
	b	LBB0_718
LBB0_717:
	ldr	w8, [sp, #424]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #424]
LBB0_718:
	ldr	w8, [sp, #424]
	ldr	w9, [sp, #412]
	neg	w9, w9
	str	w8, [sp, #664]
	str	w9, [sp, #660]
	add	x8, sp, #424
	str	x8, [sp, #648]
	ldr	w8, [sp, #660]
	cbnz	w8, LBB0_720
; %bb.719:
	ldr	w8, [sp, #664]
	str	w8, [sp, #644]
	b	LBB0_724
LBB0_720:
	ldr	w8, [sp, #660]
	cmp	w8, #32
	b.ge	LBB0_722
; %bb.721:
	ldr	w8, [sp, #664]
	ldr	w9, [sp, #660]
	lsr	w8, w8, w9
	ldr	w9, [sp, #664]
	ldr	w10, [sp, #660]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #644]
	b	LBB0_723
LBB0_722:
	ldr	w8, [sp, #664]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #644]
LBB0_723:
	b	LBB0_724
LBB0_724:                               ; %shift32RightJamming.exit16
	ldr	w8, [sp, #644]
	ldr	x9, [sp, #648]
	str	w8, [x9]
	ldr	w8, [sp, #420]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #420]
LBB0_725:
	ldr	w8, [sp, #420]
	ldr	w9, [sp, #424]
	sub	w8, w8, w9
	str	w8, [sp, #416]
	ldr	w8, [sp, #432]
	str	w8, [sp, #428]
	ldr	w8, [sp, #440]
	eor	w8, w8, #0x1
	str	w8, [sp, #440]
	b	LBB0_766
LBB0_726:
	ldr	w8, [sp, #424]
	cbz	w8, LBB0_754
; %bb.727:
	ldr	w8, [sp, #448]
	ldr	w9, [sp, #444]
	str	w8, [sp, #616]
	str	w9, [sp, #612]
	ldr	w8, [sp, #616]
	str	w8, [sp, #640]
	ldr	w8, [sp, #640]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #608]
	ldr	w8, [sp, #616]
	str	w8, [sp, #636]
	ldr	w8, [sp, #636]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_729
; %bb.728:
	ldr	w8, [sp, #636]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_729:                               ; %float32_is_signaling_nan.exit15
	and	w8, w8, #0x1
	str	w8, [sp, #604]
	ldr	w8, [sp, #612]
	str	w8, [sp, #632]
	ldr	w8, [sp, #632]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #600]
	ldr	w8, [sp, #612]
	str	w8, [sp, #628]
	ldr	w8, [sp, #628]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_731
; %bb.730:
	ldr	w8, [sp, #628]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_731:                               ; %float32_is_signaling_nan.exit14
	and	w8, w8, #0x1
	str	w8, [sp, #596]
	ldr	w8, [sp, #616]
	orr	w8, w8, #0x400000
	str	w8, [sp, #616]
	ldr	w8, [sp, #612]
	orr	w8, w8, #0x400000
	str	w8, [sp, #612]
	ldr	w8, [sp, #604]
	ldr	w9, [sp, #596]
	orr	w8, w8, w9
	cbz	w8, LBB0_733
; %bb.732:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #624]
	ldr	w8, [sp, #624]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_733:
	ldr	w8, [sp, #604]
	cbz	w8, LBB0_740
; %bb.734:
	ldr	w8, [sp, #596]
	cbz	w8, LBB0_736
; %bb.735:
	b	LBB0_744
LBB0_736:
	ldr	w8, [sp, #600]
	cbz	w8, LBB0_738
; %bb.737:
	ldr	w8, [sp, #612]
	b	LBB0_739
LBB0_738:
	ldr	w8, [sp, #616]
LBB0_739:
	str	w8, [sp, #620]
	b	LBB0_753
LBB0_740:
	ldr	w8, [sp, #608]
	cbz	w8, LBB0_752
; %bb.741:
	ldr	w8, [sp, #596]
	ldr	w9, [sp, #600]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_743
; %bb.742:
	ldr	w8, [sp, #616]
	str	w8, [sp, #620]
	b	LBB0_753
LBB0_743:
	b	LBB0_744
LBB0_744:
	ldr	w8, [sp, #616]
	lsl	w8, w8, #1
	ldr	w9, [sp, #612]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_746
; %bb.745:
	ldr	w8, [sp, #612]
	str	w8, [sp, #620]
	b	LBB0_753
LBB0_746:
	ldr	w8, [sp, #612]
	lsl	w8, w8, #1
	ldr	w9, [sp, #616]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_748
; %bb.747:
	ldr	w8, [sp, #616]
	str	w8, [sp, #620]
	b	LBB0_753
LBB0_748:
	ldr	w8, [sp, #616]
	ldr	w9, [sp, #612]
	cmp	w8, w9
	b.hs	LBB0_750
; %bb.749:
	ldr	w8, [sp, #616]
	b	LBB0_751
LBB0_750:
	ldr	w8, [sp, #612]
LBB0_751:
	str	w8, [sp, #620]
	b	LBB0_753
LBB0_752:
	ldr	w8, [sp, #612]
	str	w8, [sp, #620]
LBB0_753:                               ; %propagateFloat32NaN.exit13
	ldr	w8, [sp, #620]
	str	w8, [sp, #452]
	b	LBB0_808
LBB0_754:
	ldr	w8, [sp, #448]
	str	w8, [sp, #452]
	b	LBB0_808
LBB0_755:
	ldr	w8, [sp, #432]
	cbnz	w8, LBB0_757
; %bb.756:
	ldr	w8, [sp, #412]
	sub	w8, w8, #1
	str	w8, [sp, #412]
	b	LBB0_758
LBB0_757:
	ldr	w8, [sp, #420]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #420]
LBB0_758:
	ldr	w8, [sp, #420]
	ldr	w9, [sp, #412]
	str	w8, [sp, #592]
	str	w9, [sp, #588]
	add	x8, sp, #420
	str	x8, [sp, #576]
	ldr	w8, [sp, #588]
	cbnz	w8, LBB0_760
; %bb.759:
	ldr	w8, [sp, #592]
	str	w8, [sp, #572]
	b	LBB0_764
LBB0_760:
	ldr	w8, [sp, #588]
	cmp	w8, #32
	b.ge	LBB0_762
; %bb.761:
	ldr	w8, [sp, #592]
	ldr	w9, [sp, #588]
	lsr	w8, w8, w9
	ldr	w9, [sp, #592]
	ldr	w10, [sp, #588]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #572]
	b	LBB0_763
LBB0_762:
	ldr	w8, [sp, #592]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #572]
LBB0_763:
	b	LBB0_764
LBB0_764:                               ; %shift32RightJamming.exit12
	ldr	w8, [sp, #572]
	ldr	x9, [sp, #576]
	str	w8, [x9]
	ldr	w8, [sp, #424]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #424]
LBB0_765:
	ldr	w8, [sp, #424]
	ldr	w9, [sp, #420]
	sub	w8, w8, w9
	str	w8, [sp, #416]
	ldr	w8, [sp, #436]
	str	w8, [sp, #428]
LBB0_766:
	ldr	w8, [sp, #428]
	sub	w8, w8, #1
	str	w8, [sp, #428]
	ldr	w8, [sp, #440]
	ldr	w9, [sp, #428]
	ldr	w10, [sp, #416]
	str	w8, [sp, #468]
	str	w9, [sp, #464]
	str	w10, [sp, #460]
	ldr	w8, [sp, #460]
	str	w8, [sp, #568]
	str	wzr, [sp, #564]
	ldr	w8, [sp, #568]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_768
; %bb.767:
	ldr	w8, [sp, #564]
	add	w8, w8, #16
	str	w8, [sp, #564]
	ldr	w8, [sp, #568]
	lsl	w8, w8, #16
	str	w8, [sp, #568]
LBB0_768:
	ldr	w8, [sp, #568]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_770
; %bb.769:
	ldr	w8, [sp, #564]
	add	w8, w8, #8
	str	w8, [sp, #564]
	ldr	w8, [sp, #568]
	lsl	w8, w8, #8
	str	w8, [sp, #568]
LBB0_770:                               ; %countLeadingZeros32.exit
	ldr	w8, [sp, #568]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #564]
	add	w8, w9, w8
	str	w8, [sp, #564]
	ldr	w8, [sp, #564]
	sub	w8, w8, #1
	str	w8, [sp, #456]
	ldr	w8, [sp, #468]
	ldr	w9, [sp, #464]
	ldr	w10, [sp, #456]
	sub	w9, w9, w10
	ldr	w10, [sp, #460]
	ldr	w11, [sp, #456]
	lsl	w10, w10, w11
	str	w8, [sp, #500]
	str	w9, [sp, #496]
	str	w10, [sp, #492]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #488]
	ldr	w8, [sp, #488]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #484]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #480]
	ldr	w8, [sp, #484]
	cbnz	w8, LBB0_782
; %bb.771:
	ldr	w8, [sp, #488]
	cmp	w8, #1
	b.ne	LBB0_773
; %bb.772:
	str	wzr, [sp, #480]
	b	LBB0_781
LBB0_773:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #480]
	ldr	w8, [sp, #500]
	cbz	w8, LBB0_777
; %bb.774:
	ldr	w8, [sp, #488]
	cmp	w8, #3
	b.ne	LBB0_776
; %bb.775:
	str	wzr, [sp, #480]
LBB0_776:
	b	LBB0_780
LBB0_777:
	ldr	w8, [sp, #488]
	cmp	w8, #2
	b.ne	LBB0_779
; %bb.778:
	str	wzr, [sp, #480]
LBB0_779:
	b	LBB0_780
LBB0_780:
	b	LBB0_781
LBB0_781:
	b	LBB0_782
LBB0_782:
	ldr	w8, [sp, #492]
	and	w8, w8, #0x7f
	str	w8, [sp, #476]
	ldr	w8, [sp, #496]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_802
; %bb.783:
	ldr	w8, [sp, #496]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_786
; %bb.784:
	ldr	w8, [sp, #496]
	cmp	w8, #253
	b.ne	LBB0_787
; %bb.785:
	ldr	w8, [sp, #492]
	ldr	w9, [sp, #480]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_787
LBB0_786:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #560]
	ldr	w8, [sp, #560]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #500]
	str	w8, [sp, #556]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #552]
	str	wzr, [sp, #548]
	ldr	w8, [sp, #556]
	ldr	w9, [sp, #552]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #548]
	add	w8, w8, w9
	ldr	w9, [sp, #480]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #504]
	b	LBB0_807
LBB0_787:
	ldr	w8, [sp, #496]
	tbz	w8, #31, LBB0_801
; %bb.788:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_791
; %bb.789:
	ldr	w9, [sp, #496]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_791
; %bb.790:
	ldr	w8, [sp, #492]
	ldr	w9, [sp, #480]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_791:
	and	w8, w8, #0x1
	str	w8, [sp, #472]
	ldr	w8, [sp, #492]
	ldr	w9, [sp, #496]
	neg	w9, w9
	str	w8, [sp, #544]
	str	w9, [sp, #540]
	add	x8, sp, #492
	str	x8, [sp, #528]
	ldr	w8, [sp, #540]
	cbnz	w8, LBB0_793
; %bb.792:
	ldr	w8, [sp, #544]
	str	w8, [sp, #524]
	b	LBB0_797
LBB0_793:
	ldr	w8, [sp, #540]
	cmp	w8, #32
	b.ge	LBB0_795
; %bb.794:
	ldr	w8, [sp, #544]
	ldr	w9, [sp, #540]
	lsr	w8, w8, w9
	ldr	w9, [sp, #544]
	ldr	w10, [sp, #540]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #524]
	b	LBB0_796
LBB0_795:
	ldr	w8, [sp, #544]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #524]
LBB0_796:
	b	LBB0_797
LBB0_797:                               ; %shift32RightJamming.exit11
	ldr	w8, [sp, #524]
	ldr	x9, [sp, #528]
	str	w8, [x9]
	str	wzr, [sp, #496]
	ldr	w8, [sp, #492]
	and	w8, w8, #0x7f
	str	w8, [sp, #476]
	ldr	w8, [sp, #472]
	cbz	w8, LBB0_800
; %bb.798:
	ldr	w8, [sp, #476]
	cbz	w8, LBB0_800
; %bb.799:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #520]
	ldr	w8, [sp, #520]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_800:
	b	LBB0_801
LBB0_801:
	b	LBB0_802
LBB0_802:
	ldr	w8, [sp, #476]
	cbz	w8, LBB0_804
; %bb.803:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_804:
	ldr	w8, [sp, #492]
	ldr	w9, [sp, #480]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #492]
	ldr	w8, [sp, #476]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #484]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #492]
	and	w8, w9, w8
	str	w8, [sp, #492]
	ldr	w8, [sp, #492]
	cbnz	w8, LBB0_806
; %bb.805:
	str	wzr, [sp, #496]
LBB0_806:
	ldr	w8, [sp, #500]
	ldr	w9, [sp, #496]
	ldr	w10, [sp, #492]
	str	w8, [sp, #516]
	str	w9, [sp, #512]
	str	w10, [sp, #508]
	ldr	w8, [sp, #516]
	ldr	w9, [sp, #512]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #508]
	add	w8, w8, w9
	str	w8, [sp, #504]
LBB0_807:                               ; %roundAndPackFloat32.exit10
	ldr	w8, [sp, #504]
	str	w8, [sp, #452]
LBB0_808:                               ; %subFloat32Sigs.exit
	ldr	w8, [sp, #452]
	str	w8, [sp, #48]
	b	LBB0_966
LBB0_809:
	ldr	w8, [sp, #44]
	ldr	w9, [sp, #40]
	ldr	w10, [sp, #36]
	str	w8, [sp, #88]
	str	w9, [sp, #84]
	str	w10, [sp, #80]
	ldr	w8, [sp, #88]
	str	w8, [sp, #408]
	ldr	w8, [sp, #408]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #64]
	ldr	w8, [sp, #88]
	str	w8, [sp, #404]
	ldr	w8, [sp, #404]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #76]
	ldr	w8, [sp, #84]
	str	w8, [sp, #400]
	ldr	w8, [sp, #400]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #60]
	ldr	w8, [sp, #84]
	str	w8, [sp, #396]
	ldr	w8, [sp, #396]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #72]
	ldr	w8, [sp, #76]
	ldr	w9, [sp, #72]
	sub	w8, w8, w9
	str	w8, [sp, #52]
	ldr	w8, [sp, #64]
	lsl	w8, w8, #6
	str	w8, [sp, #64]
	ldr	w8, [sp, #60]
	lsl	w8, w8, #6
	str	w8, [sp, #60]
	ldr	w8, [sp, #52]
	cmp	wzr, w8
	b.ge	LBB0_850
; %bb.810:
	ldr	w8, [sp, #76]
	cmp	w8, #255
	b.ne	LBB0_840
; %bb.811:
	ldr	w8, [sp, #64]
	cbz	w8, LBB0_839
; %bb.812:
	ldr	w8, [sp, #88]
	ldr	w9, [sp, #84]
	str	w8, [sp, #368]
	str	w9, [sp, #364]
	ldr	w8, [sp, #368]
	str	w8, [sp, #392]
	ldr	w8, [sp, #392]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #360]
	ldr	w8, [sp, #368]
	str	w8, [sp, #388]
	ldr	w8, [sp, #388]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_814
; %bb.813:
	ldr	w8, [sp, #388]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_814:                               ; %float32_is_signaling_nan.exit9
	and	w8, w8, #0x1
	str	w8, [sp, #356]
	ldr	w8, [sp, #364]
	str	w8, [sp, #384]
	ldr	w8, [sp, #384]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #352]
	ldr	w8, [sp, #364]
	str	w8, [sp, #380]
	ldr	w8, [sp, #380]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_816
; %bb.815:
	ldr	w8, [sp, #380]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_816:                               ; %float32_is_signaling_nan.exit8
	and	w8, w8, #0x1
	str	w8, [sp, #348]
	ldr	w8, [sp, #368]
	orr	w8, w8, #0x400000
	str	w8, [sp, #368]
	ldr	w8, [sp, #364]
	orr	w8, w8, #0x400000
	str	w8, [sp, #364]
	ldr	w8, [sp, #356]
	ldr	w9, [sp, #348]
	orr	w8, w8, w9
	cbz	w8, LBB0_818
; %bb.817:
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
LBB0_818:
	ldr	w8, [sp, #356]
	cbz	w8, LBB0_825
; %bb.819:
	ldr	w8, [sp, #348]
	cbz	w8, LBB0_821
; %bb.820:
	b	LBB0_829
LBB0_821:
	ldr	w8, [sp, #352]
	cbz	w8, LBB0_823
; %bb.822:
	ldr	w8, [sp, #364]
	b	LBB0_824
LBB0_823:
	ldr	w8, [sp, #368]
LBB0_824:
	str	w8, [sp, #372]
	b	LBB0_838
LBB0_825:
	ldr	w8, [sp, #360]
	cbz	w8, LBB0_837
; %bb.826:
	ldr	w8, [sp, #348]
	ldr	w9, [sp, #352]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_828
; %bb.827:
	ldr	w8, [sp, #368]
	str	w8, [sp, #372]
	b	LBB0_838
LBB0_828:
	b	LBB0_829
LBB0_829:
	ldr	w8, [sp, #368]
	lsl	w8, w8, #1
	ldr	w9, [sp, #364]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_831
; %bb.830:
	ldr	w8, [sp, #364]
	str	w8, [sp, #372]
	b	LBB0_838
LBB0_831:
	ldr	w8, [sp, #364]
	lsl	w8, w8, #1
	ldr	w9, [sp, #368]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_833
; %bb.832:
	ldr	w8, [sp, #368]
	str	w8, [sp, #372]
	b	LBB0_838
LBB0_833:
	ldr	w8, [sp, #368]
	ldr	w9, [sp, #364]
	cmp	w8, w9
	b.hs	LBB0_835
; %bb.834:
	ldr	w8, [sp, #368]
	b	LBB0_836
LBB0_835:
	ldr	w8, [sp, #364]
LBB0_836:
	str	w8, [sp, #372]
	b	LBB0_838
LBB0_837:
	ldr	w8, [sp, #364]
	str	w8, [sp, #372]
LBB0_838:                               ; %propagateFloat32NaN.exit7
	ldr	w8, [sp, #372]
	str	w8, [sp, #92]
	b	LBB0_965
LBB0_839:
	ldr	w8, [sp, #88]
	str	w8, [sp, #92]
	b	LBB0_965
LBB0_840:
	ldr	w8, [sp, #72]
	cbnz	w8, LBB0_842
; %bb.841:
	ldr	w8, [sp, #52]
	sub	w8, w8, #1
	str	w8, [sp, #52]
	b	LBB0_843
LBB0_842:
	ldr	w8, [sp, #60]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #60]
LBB0_843:
	ldr	w8, [sp, #60]
	ldr	w9, [sp, #52]
	str	w8, [sp, #344]
	str	w9, [sp, #340]
	add	x8, sp, #60
	str	x8, [sp, #328]
	ldr	w8, [sp, #340]
	cbnz	w8, LBB0_845
; %bb.844:
	ldr	w8, [sp, #344]
	str	w8, [sp, #324]
	b	LBB0_849
LBB0_845:
	ldr	w8, [sp, #340]
	cmp	w8, #32
	b.ge	LBB0_847
; %bb.846:
	ldr	w8, [sp, #344]
	ldr	w9, [sp, #340]
	lsr	w8, w8, w9
	ldr	w9, [sp, #344]
	ldr	w10, [sp, #340]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #324]
	b	LBB0_848
LBB0_847:
	ldr	w8, [sp, #344]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #324]
LBB0_848:
	b	LBB0_849
LBB0_849:                               ; %shift32RightJamming.exit6
	ldr	w8, [sp, #324]
	ldr	x9, [sp, #328]
	str	w8, [x9]
	ldr	w8, [sp, #76]
	str	w8, [sp, #68]
	b	LBB0_924
LBB0_850:
	ldr	w8, [sp, #52]
	tbz	w8, #31, LBB0_891
; %bb.851:
	ldr	w8, [sp, #72]
	cmp	w8, #255
	b.ne	LBB0_881
; %bb.852:
	ldr	w8, [sp, #60]
	cbz	w8, LBB0_880
; %bb.853:
	ldr	w8, [sp, #88]
	ldr	w9, [sp, #84]
	str	w8, [sp, #296]
	str	w9, [sp, #292]
	ldr	w8, [sp, #296]
	str	w8, [sp, #320]
	ldr	w8, [sp, #320]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #288]
	ldr	w8, [sp, #296]
	str	w8, [sp, #316]
	ldr	w8, [sp, #316]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_855
; %bb.854:
	ldr	w8, [sp, #316]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_855:                               ; %float32_is_signaling_nan.exit5
	and	w8, w8, #0x1
	str	w8, [sp, #284]
	ldr	w8, [sp, #292]
	str	w8, [sp, #312]
	ldr	w8, [sp, #312]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #280]
	ldr	w8, [sp, #292]
	str	w8, [sp, #308]
	ldr	w8, [sp, #308]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_857
; %bb.856:
	ldr	w8, [sp, #308]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_857:                               ; %float32_is_signaling_nan.exit4
	and	w8, w8, #0x1
	str	w8, [sp, #276]
	ldr	w8, [sp, #296]
	orr	w8, w8, #0x400000
	str	w8, [sp, #296]
	ldr	w8, [sp, #292]
	orr	w8, w8, #0x400000
	str	w8, [sp, #292]
	ldr	w8, [sp, #284]
	ldr	w9, [sp, #276]
	orr	w8, w8, w9
	cbz	w8, LBB0_859
; %bb.858:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #304]
	ldr	w8, [sp, #304]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_859:
	ldr	w8, [sp, #284]
	cbz	w8, LBB0_866
; %bb.860:
	ldr	w8, [sp, #276]
	cbz	w8, LBB0_862
; %bb.861:
	b	LBB0_870
LBB0_862:
	ldr	w8, [sp, #280]
	cbz	w8, LBB0_864
; %bb.863:
	ldr	w8, [sp, #292]
	b	LBB0_865
LBB0_864:
	ldr	w8, [sp, #296]
LBB0_865:
	str	w8, [sp, #300]
	b	LBB0_879
LBB0_866:
	ldr	w8, [sp, #288]
	cbz	w8, LBB0_878
; %bb.867:
	ldr	w8, [sp, #276]
	ldr	w9, [sp, #280]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_869
; %bb.868:
	ldr	w8, [sp, #296]
	str	w8, [sp, #300]
	b	LBB0_879
LBB0_869:
	b	LBB0_870
LBB0_870:
	ldr	w8, [sp, #296]
	lsl	w8, w8, #1
	ldr	w9, [sp, #292]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_872
; %bb.871:
	ldr	w8, [sp, #292]
	str	w8, [sp, #300]
	b	LBB0_879
LBB0_872:
	ldr	w8, [sp, #292]
	lsl	w8, w8, #1
	ldr	w9, [sp, #296]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_874
; %bb.873:
	ldr	w8, [sp, #296]
	str	w8, [sp, #300]
	b	LBB0_879
LBB0_874:
	ldr	w8, [sp, #296]
	ldr	w9, [sp, #292]
	cmp	w8, w9
	b.hs	LBB0_876
; %bb.875:
	ldr	w8, [sp, #296]
	b	LBB0_877
LBB0_876:
	ldr	w8, [sp, #292]
LBB0_877:
	str	w8, [sp, #300]
	b	LBB0_879
LBB0_878:
	ldr	w8, [sp, #292]
	str	w8, [sp, #300]
LBB0_879:                               ; %propagateFloat32NaN.exit3
	ldr	w8, [sp, #300]
	str	w8, [sp, #92]
	b	LBB0_965
LBB0_880:
	ldr	w8, [sp, #80]
	str	w8, [sp, #272]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #268]
	str	wzr, [sp, #264]
	ldr	w8, [sp, #272]
	ldr	w9, [sp, #268]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #264]
	add	w8, w8, w9
	str	w8, [sp, #92]
	b	LBB0_965
LBB0_881:
	ldr	w8, [sp, #76]
	cbnz	w8, LBB0_883
; %bb.882:
	ldr	w8, [sp, #52]
	add	w8, w8, #1
	str	w8, [sp, #52]
	b	LBB0_884
LBB0_883:
	ldr	w8, [sp, #64]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #64]
LBB0_884:
	ldr	w8, [sp, #64]
	ldr	w9, [sp, #52]
	neg	w9, w9
	str	w8, [sp, #260]
	str	w9, [sp, #256]
	add	x8, sp, #64
	str	x8, [sp, #248]
	ldr	w8, [sp, #256]
	cbnz	w8, LBB0_886
; %bb.885:
	ldr	w8, [sp, #260]
	str	w8, [sp, #244]
	b	LBB0_890
LBB0_886:
	ldr	w8, [sp, #256]
	cmp	w8, #32
	b.ge	LBB0_888
; %bb.887:
	ldr	w8, [sp, #260]
	ldr	w9, [sp, #256]
	lsr	w8, w8, w9
	ldr	w9, [sp, #260]
	ldr	w10, [sp, #256]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #244]
	b	LBB0_889
LBB0_888:
	ldr	w8, [sp, #260]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #244]
LBB0_889:
	b	LBB0_890
LBB0_890:                               ; %shift32RightJamming.exit2
	ldr	w8, [sp, #244]
	ldr	x9, [sp, #248]
	str	w8, [x9]
	ldr	w8, [sp, #72]
	str	w8, [sp, #68]
	b	LBB0_924
LBB0_891:
	ldr	w8, [sp, #76]
	cmp	w8, #255
	b.ne	LBB0_921
; %bb.892:
	ldr	w8, [sp, #64]
	ldr	w9, [sp, #60]
	orr	w8, w8, w9
	cbz	w8, LBB0_920
; %bb.893:
	ldr	w8, [sp, #88]
	ldr	w9, [sp, #84]
	str	w8, [sp, #216]
	str	w9, [sp, #212]
	ldr	w8, [sp, #216]
	str	w8, [sp, #240]
	ldr	w8, [sp, #240]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #208]
	ldr	w8, [sp, #216]
	str	w8, [sp, #236]
	ldr	w8, [sp, #236]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_895
; %bb.894:
	ldr	w8, [sp, #236]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_895:                               ; %float32_is_signaling_nan.exit1
	and	w8, w8, #0x1
	str	w8, [sp, #204]
	ldr	w8, [sp, #212]
	str	w8, [sp, #232]
	ldr	w8, [sp, #232]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #200]
	ldr	w8, [sp, #212]
	str	w8, [sp, #228]
	ldr	w8, [sp, #228]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_897
; %bb.896:
	ldr	w8, [sp, #228]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_897:                               ; %float32_is_signaling_nan.exit
	and	w8, w8, #0x1
	str	w8, [sp, #196]
	ldr	w8, [sp, #216]
	orr	w8, w8, #0x400000
	str	w8, [sp, #216]
	ldr	w8, [sp, #212]
	orr	w8, w8, #0x400000
	str	w8, [sp, #212]
	ldr	w8, [sp, #204]
	ldr	w9, [sp, #196]
	orr	w8, w8, w9
	cbz	w8, LBB0_899
; %bb.898:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #224]
	ldr	w8, [sp, #224]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_899:
	ldr	w8, [sp, #204]
	cbz	w8, LBB0_906
; %bb.900:
	ldr	w8, [sp, #196]
	cbz	w8, LBB0_902
; %bb.901:
	b	LBB0_910
LBB0_902:
	ldr	w8, [sp, #200]
	cbz	w8, LBB0_904
; %bb.903:
	ldr	w8, [sp, #212]
	b	LBB0_905
LBB0_904:
	ldr	w8, [sp, #216]
LBB0_905:
	str	w8, [sp, #220]
	b	LBB0_919
LBB0_906:
	ldr	w8, [sp, #208]
	cbz	w8, LBB0_918
; %bb.907:
	ldr	w8, [sp, #196]
	ldr	w9, [sp, #200]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_909
; %bb.908:
	ldr	w8, [sp, #216]
	str	w8, [sp, #220]
	b	LBB0_919
LBB0_909:
	b	LBB0_910
LBB0_910:
	ldr	w8, [sp, #216]
	lsl	w8, w8, #1
	ldr	w9, [sp, #212]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_912
; %bb.911:
	ldr	w8, [sp, #212]
	str	w8, [sp, #220]
	b	LBB0_919
LBB0_912:
	ldr	w8, [sp, #212]
	lsl	w8, w8, #1
	ldr	w9, [sp, #216]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_914
; %bb.913:
	ldr	w8, [sp, #216]
	str	w8, [sp, #220]
	b	LBB0_919
LBB0_914:
	ldr	w8, [sp, #216]
	ldr	w9, [sp, #212]
	cmp	w8, w9
	b.hs	LBB0_916
; %bb.915:
	ldr	w8, [sp, #216]
	b	LBB0_917
LBB0_916:
	ldr	w8, [sp, #212]
LBB0_917:
	str	w8, [sp, #220]
	b	LBB0_919
LBB0_918:
	ldr	w8, [sp, #212]
	str	w8, [sp, #220]
LBB0_919:                               ; %propagateFloat32NaN.exit
	ldr	w8, [sp, #220]
	str	w8, [sp, #92]
	b	LBB0_965
LBB0_920:
	ldr	w8, [sp, #88]
	str	w8, [sp, #92]
	b	LBB0_965
LBB0_921:
	ldr	w8, [sp, #76]
	cbnz	w8, LBB0_923
; %bb.922:
	ldr	w8, [sp, #80]
	ldr	w9, [sp, #64]
	ldr	w10, [sp, #60]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #192]
	str	wzr, [sp, #188]
	str	w9, [sp, #184]
	ldr	w8, [sp, #192]
	ldr	w9, [sp, #188]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #184]
	add	w8, w8, w9
	str	w8, [sp, #92]
	b	LBB0_965
LBB0_923:
	ldr	w8, [sp, #64]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #60]
	add	w8, w8, w9
	str	w8, [sp, #56]
	ldr	w8, [sp, #76]
	str	w8, [sp, #68]
	b	LBB0_927
LBB0_924:
	ldr	w8, [sp, #64]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #64]
	ldr	w8, [sp, #64]
	ldr	w9, [sp, #60]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #56]
	ldr	w8, [sp, #68]
	sub	w8, w8, #1
	str	w8, [sp, #68]
	ldr	w8, [sp, #56]
	tbz	w8, #31, LBB0_926
; %bb.925:
	ldr	w8, [sp, #64]
	ldr	w9, [sp, #60]
	add	w8, w8, w9
	str	w8, [sp, #56]
	ldr	w8, [sp, #68]
	add	w8, w8, #1
	str	w8, [sp, #68]
LBB0_926:
	b	LBB0_927
LBB0_927:
	ldr	w8, [sp, #80]
	ldr	w9, [sp, #68]
	ldr	w10, [sp, #56]
	str	w8, [sp, #124]
	str	w9, [sp, #120]
	str	w10, [sp, #116]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #112]
	ldr	w8, [sp, #112]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #108]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #104]
	ldr	w8, [sp, #108]
	cbnz	w8, LBB0_939
; %bb.928:
	ldr	w8, [sp, #112]
	cmp	w8, #1
	b.ne	LBB0_930
; %bb.929:
	str	wzr, [sp, #104]
	b	LBB0_938
LBB0_930:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #104]
	ldr	w8, [sp, #124]
	cbz	w8, LBB0_934
; %bb.931:
	ldr	w8, [sp, #112]
	cmp	w8, #3
	b.ne	LBB0_933
; %bb.932:
	str	wzr, [sp, #104]
LBB0_933:
	b	LBB0_937
LBB0_934:
	ldr	w8, [sp, #112]
	cmp	w8, #2
	b.ne	LBB0_936
; %bb.935:
	str	wzr, [sp, #104]
LBB0_936:
	b	LBB0_937
LBB0_937:
	b	LBB0_938
LBB0_938:
	b	LBB0_939
LBB0_939:
	ldr	w8, [sp, #116]
	and	w8, w8, #0x7f
	str	w8, [sp, #100]
	ldr	w8, [sp, #120]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_959
; %bb.940:
	ldr	w8, [sp, #120]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_943
; %bb.941:
	ldr	w8, [sp, #120]
	cmp	w8, #253
	b.ne	LBB0_944
; %bb.942:
	ldr	w8, [sp, #116]
	ldr	w9, [sp, #104]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_944
LBB0_943:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #180]
	ldr	w8, [sp, #180]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #124]
	str	w8, [sp, #176]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #172]
	str	wzr, [sp, #168]
	ldr	w8, [sp, #176]
	ldr	w9, [sp, #172]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #168]
	add	w8, w8, w9
	ldr	w9, [sp, #104]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #128]
	b	LBB0_964
LBB0_944:
	ldr	w8, [sp, #120]
	tbz	w8, #31, LBB0_958
; %bb.945:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_948
; %bb.946:
	ldr	w9, [sp, #120]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_948
; %bb.947:
	ldr	w8, [sp, #116]
	ldr	w9, [sp, #104]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_948:
	and	w8, w8, #0x1
	str	w8, [sp, #96]
	ldr	w8, [sp, #116]
	ldr	w9, [sp, #120]
	neg	w9, w9
	str	w8, [sp, #164]
	str	w9, [sp, #160]
	add	x8, sp, #116
	str	x8, [sp, #152]
	ldr	w8, [sp, #160]
	cbnz	w8, LBB0_950
; %bb.949:
	ldr	w8, [sp, #164]
	str	w8, [sp, #148]
	b	LBB0_954
LBB0_950:
	ldr	w8, [sp, #160]
	cmp	w8, #32
	b.ge	LBB0_952
; %bb.951:
	ldr	w8, [sp, #164]
	ldr	w9, [sp, #160]
	lsr	w8, w8, w9
	ldr	w9, [sp, #164]
	ldr	w10, [sp, #160]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #148]
	b	LBB0_953
LBB0_952:
	ldr	w8, [sp, #164]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #148]
LBB0_953:
	b	LBB0_954
LBB0_954:                               ; %shift32RightJamming.exit
	ldr	w8, [sp, #148]
	ldr	x9, [sp, #152]
	str	w8, [x9]
	str	wzr, [sp, #120]
	ldr	w8, [sp, #116]
	and	w8, w8, #0x7f
	str	w8, [sp, #100]
	ldr	w8, [sp, #96]
	cbz	w8, LBB0_957
; %bb.955:
	ldr	w8, [sp, #100]
	cbz	w8, LBB0_957
; %bb.956:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #144]
	ldr	w8, [sp, #144]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_957:
	b	LBB0_958
LBB0_958:
	b	LBB0_959
LBB0_959:
	ldr	w8, [sp, #100]
	cbz	w8, LBB0_961
; %bb.960:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_961:
	ldr	w8, [sp, #116]
	ldr	w9, [sp, #104]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #116]
	ldr	w8, [sp, #100]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #108]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #116]
	and	w8, w9, w8
	str	w8, [sp, #116]
	ldr	w8, [sp, #116]
	cbnz	w8, LBB0_963
; %bb.962:
	str	wzr, [sp, #120]
LBB0_963:
	ldr	w8, [sp, #124]
	ldr	w9, [sp, #120]
	ldr	w10, [sp, #116]
	str	w8, [sp, #140]
	str	w9, [sp, #136]
	str	w10, [sp, #132]
	ldr	w8, [sp, #140]
	ldr	w9, [sp, #136]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #132]
	add	w8, w8, w9
	str	w8, [sp, #128]
LBB0_964:                               ; %roundAndPackFloat32.exit
	ldr	w8, [sp, #128]
	str	w8, [sp, #92]
LBB0_965:                               ; %addFloat32Sigs.exit
	ldr	w8, [sp, #92]
	str	w8, [sp, #48]
LBB0_966:                               ; %float32_sub.exit
	ldr	w8, [sp, #48]
	str	w8, [sp, #28]
	ldr	s0, [sp, #20]
	ldr	s1, [sp, #24]
	ldr	s2, [sp, #28]
	add	sp, sp, #2384
	ldp	x28, x27, [sp], #16             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_vectorDot                      ; -- Begin function vectorDot
	.p2align	2
_vectorDot:                             ; @vectorDot
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-16]!           ; 16-byte Folded Spill
	sub	sp, sp, #2896
	.cfi_def_cfa_offset 2912
	.cfi_offset w27, -8
	.cfi_offset w28, -16
	str	x0, [sp, #16]
	str	x1, [sp, #8]
	ldr	x8, [sp, #16]
	ldr	s0, [x8]
	ldr	x8, [sp, #8]
	ldr	s1, [x8]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #2504]
	str	w9, [sp, #2500]
	ldr	w8, [sp, #2504]
	str	w8, [sp, #2892]
	ldr	w8, [sp, #2892]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2472]
	ldr	w8, [sp, #2504]
	str	w8, [sp, #2888]
	ldr	w8, [sp, #2888]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2484]
	ldr	w8, [sp, #2504]
	str	w8, [sp, #2884]
	ldr	w8, [sp, #2884]
	lsr	w8, w8, #31
	str	w8, [sp, #2496]
	ldr	w8, [sp, #2500]
	str	w8, [sp, #2880]
	ldr	w8, [sp, #2880]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2468]
	ldr	w8, [sp, #2500]
	str	w8, [sp, #2876]
	ldr	w8, [sp, #2876]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2480]
	ldr	w8, [sp, #2500]
	str	w8, [sp, #2872]
	ldr	w8, [sp, #2872]
	lsr	w8, w8, #31
	str	w8, [sp, #2492]
	ldr	w8, [sp, #2496]
	ldr	w9, [sp, #2492]
	eor	w8, w8, w9
	str	w8, [sp, #2488]
	ldr	w8, [sp, #2484]
	cmp	w8, #255
	b.ne	LBB1_34
; %bb.1:
	ldr	w8, [sp, #2472]
	cbnz	w8, LBB1_4
; %bb.2:
	ldr	w8, [sp, #2480]
	cmp	w8, #255
	b.ne	LBB1_31
; %bb.3:
	ldr	w8, [sp, #2468]
	cbz	w8, LBB1_31
LBB1_4:
	ldr	w8, [sp, #2504]
	ldr	w9, [sp, #2500]
	str	w8, [sp, #2844]
	str	w9, [sp, #2840]
	ldr	w8, [sp, #2844]
	str	w8, [sp, #2868]
	ldr	w8, [sp, #2868]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2836]
	ldr	w8, [sp, #2844]
	str	w8, [sp, #2864]
	ldr	w8, [sp, #2864]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_6
; %bb.5:
	ldr	w8, [sp, #2864]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_6:                                 ; %float32_is_signaling_nan.exit84
	and	w8, w8, #0x1
	str	w8, [sp, #2832]
	ldr	w8, [sp, #2840]
	str	w8, [sp, #2860]
	ldr	w8, [sp, #2860]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2828]
	ldr	w8, [sp, #2840]
	str	w8, [sp, #2856]
	ldr	w8, [sp, #2856]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_8
; %bb.7:
	ldr	w8, [sp, #2856]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_8:                                 ; %float32_is_signaling_nan.exit83
	and	w8, w8, #0x1
	str	w8, [sp, #2824]
	ldr	w8, [sp, #2844]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2844]
	ldr	w8, [sp, #2840]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2840]
	ldr	w8, [sp, #2832]
	ldr	w9, [sp, #2824]
	orr	w8, w8, w9
	cbz	w8, LBB1_10
; %bb.9:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2852]
	ldr	w8, [sp, #2852]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_10:
	ldr	w8, [sp, #2832]
	cbz	w8, LBB1_17
; %bb.11:
	ldr	w8, [sp, #2824]
	cbz	w8, LBB1_13
; %bb.12:
	b	LBB1_21
LBB1_13:
	ldr	w8, [sp, #2828]
	cbz	w8, LBB1_15
; %bb.14:
	ldr	w8, [sp, #2840]
	b	LBB1_16
LBB1_15:
	ldr	w8, [sp, #2844]
LBB1_16:
	str	w8, [sp, #2848]
	b	LBB1_30
LBB1_17:
	ldr	w8, [sp, #2836]
	cbz	w8, LBB1_29
; %bb.18:
	ldr	w8, [sp, #2824]
	ldr	w9, [sp, #2828]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_20
; %bb.19:
	ldr	w8, [sp, #2844]
	str	w8, [sp, #2848]
	b	LBB1_30
LBB1_20:
	b	LBB1_21
LBB1_21:
	ldr	w8, [sp, #2844]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2840]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_23
; %bb.22:
	ldr	w8, [sp, #2840]
	str	w8, [sp, #2848]
	b	LBB1_30
LBB1_23:
	ldr	w8, [sp, #2840]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2844]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_25
; %bb.24:
	ldr	w8, [sp, #2844]
	str	w8, [sp, #2848]
	b	LBB1_30
LBB1_25:
	ldr	w8, [sp, #2844]
	ldr	w9, [sp, #2840]
	cmp	w8, w9
	b.hs	LBB1_27
; %bb.26:
	ldr	w8, [sp, #2844]
	b	LBB1_28
LBB1_27:
	ldr	w8, [sp, #2840]
LBB1_28:
	str	w8, [sp, #2848]
	b	LBB1_30
LBB1_29:
	ldr	w8, [sp, #2840]
	str	w8, [sp, #2848]
LBB1_30:                                ; %propagateFloat32NaN.exit82
	ldr	w8, [sp, #2848]
	str	w8, [sp, #2508]
	b	LBB1_122
LBB1_31:
	ldr	w8, [sp, #2480]
	ldr	w9, [sp, #2468]
	orr	w8, w8, w9
	cbnz	w8, LBB1_33
; %bb.32:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2820]
	ldr	w8, [sp, #2820]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #2508]
	b	LBB1_122
LBB1_33:
	ldr	w8, [sp, #2488]
	str	w8, [sp, #2816]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2812]
	str	wzr, [sp, #2808]
	ldr	w8, [sp, #2816]
	ldr	w9, [sp, #2812]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2808]
	add	w8, w8, w9
	str	w8, [sp, #2508]
	b	LBB1_122
LBB1_34:
	ldr	w8, [sp, #2480]
	cmp	w8, #255
	b.ne	LBB1_66
; %bb.35:
	ldr	w8, [sp, #2468]
	cbz	w8, LBB1_63
; %bb.36:
	ldr	w8, [sp, #2504]
	ldr	w9, [sp, #2500]
	str	w8, [sp, #2780]
	str	w9, [sp, #2776]
	ldr	w8, [sp, #2780]
	str	w8, [sp, #2804]
	ldr	w8, [sp, #2804]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2772]
	ldr	w8, [sp, #2780]
	str	w8, [sp, #2800]
	ldr	w8, [sp, #2800]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_38
; %bb.37:
	ldr	w8, [sp, #2800]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_38:                                ; %float32_is_signaling_nan.exit81
	and	w8, w8, #0x1
	str	w8, [sp, #2768]
	ldr	w8, [sp, #2776]
	str	w8, [sp, #2796]
	ldr	w8, [sp, #2796]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2764]
	ldr	w8, [sp, #2776]
	str	w8, [sp, #2792]
	ldr	w8, [sp, #2792]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_40
; %bb.39:
	ldr	w8, [sp, #2792]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_40:                                ; %float32_is_signaling_nan.exit80
	and	w8, w8, #0x1
	str	w8, [sp, #2760]
	ldr	w8, [sp, #2780]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2780]
	ldr	w8, [sp, #2776]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2776]
	ldr	w8, [sp, #2768]
	ldr	w9, [sp, #2760]
	orr	w8, w8, w9
	cbz	w8, LBB1_42
; %bb.41:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2788]
	ldr	w8, [sp, #2788]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_42:
	ldr	w8, [sp, #2768]
	cbz	w8, LBB1_49
; %bb.43:
	ldr	w8, [sp, #2760]
	cbz	w8, LBB1_45
; %bb.44:
	b	LBB1_53
LBB1_45:
	ldr	w8, [sp, #2764]
	cbz	w8, LBB1_47
; %bb.46:
	ldr	w8, [sp, #2776]
	b	LBB1_48
LBB1_47:
	ldr	w8, [sp, #2780]
LBB1_48:
	str	w8, [sp, #2784]
	b	LBB1_62
LBB1_49:
	ldr	w8, [sp, #2772]
	cbz	w8, LBB1_61
; %bb.50:
	ldr	w8, [sp, #2760]
	ldr	w9, [sp, #2764]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_52
; %bb.51:
	ldr	w8, [sp, #2780]
	str	w8, [sp, #2784]
	b	LBB1_62
LBB1_52:
	b	LBB1_53
LBB1_53:
	ldr	w8, [sp, #2780]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2776]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_55
; %bb.54:
	ldr	w8, [sp, #2776]
	str	w8, [sp, #2784]
	b	LBB1_62
LBB1_55:
	ldr	w8, [sp, #2776]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2780]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_57
; %bb.56:
	ldr	w8, [sp, #2780]
	str	w8, [sp, #2784]
	b	LBB1_62
LBB1_57:
	ldr	w8, [sp, #2780]
	ldr	w9, [sp, #2776]
	cmp	w8, w9
	b.hs	LBB1_59
; %bb.58:
	ldr	w8, [sp, #2780]
	b	LBB1_60
LBB1_59:
	ldr	w8, [sp, #2776]
LBB1_60:
	str	w8, [sp, #2784]
	b	LBB1_62
LBB1_61:
	ldr	w8, [sp, #2776]
	str	w8, [sp, #2784]
LBB1_62:                                ; %propagateFloat32NaN.exit79
	ldr	w8, [sp, #2784]
	str	w8, [sp, #2508]
	b	LBB1_122
LBB1_63:
	ldr	w8, [sp, #2484]
	ldr	w9, [sp, #2472]
	orr	w8, w8, w9
	cbnz	w8, LBB1_65
; %bb.64:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2756]
	ldr	w8, [sp, #2756]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #2508]
	b	LBB1_122
LBB1_65:
	ldr	w8, [sp, #2488]
	str	w8, [sp, #2752]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2748]
	str	wzr, [sp, #2744]
	ldr	w8, [sp, #2752]
	ldr	w9, [sp, #2748]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2744]
	add	w8, w8, w9
	str	w8, [sp, #2508]
	b	LBB1_122
LBB1_66:
	ldr	w8, [sp, #2484]
	cbnz	w8, LBB1_74
; %bb.67:
	ldr	w8, [sp, #2472]
	cbnz	w8, LBB1_69
; %bb.68:
	ldr	w8, [sp, #2488]
	str	w8, [sp, #2740]
	str	wzr, [sp, #2736]
	str	wzr, [sp, #2732]
	ldr	w8, [sp, #2740]
	ldr	w9, [sp, #2736]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2732]
	add	w8, w8, w9
	str	w8, [sp, #2508]
	b	LBB1_122
LBB1_69:
	ldr	w8, [sp, #2472]
	str	w8, [sp, #2720]
	add	x8, sp, #2484
	str	x8, [sp, #2712]
	add	x8, sp, #2472
	str	x8, [sp, #2704]
	ldr	w8, [sp, #2720]
	str	w8, [sp, #2728]
	str	wzr, [sp, #2724]
	ldr	w8, [sp, #2728]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_71
; %bb.70:
	ldr	w8, [sp, #2724]
	add	w8, w8, #16
	str	w8, [sp, #2724]
	ldr	w8, [sp, #2728]
	lsl	w8, w8, #16
	str	w8, [sp, #2728]
LBB1_71:
	ldr	w8, [sp, #2728]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_73
; %bb.72:
	ldr	w8, [sp, #2724]
	add	w8, w8, #8
	str	w8, [sp, #2724]
	ldr	w8, [sp, #2728]
	lsl	w8, w8, #8
	str	w8, [sp, #2728]
LBB1_73:                                ; %countLeadingZeros32.exit78
	ldr	w8, [sp, #2728]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #2724]
	add	w8, w9, w8
	str	w8, [sp, #2724]
	ldr	w8, [sp, #2724]
	sub	w8, w8, #8
	str	w8, [sp, #2700]
	ldr	w8, [sp, #2720]
	ldr	w9, [sp, #2700]
	lsl	w8, w8, w9
	ldr	x9, [sp, #2704]
	str	w8, [x9]
	ldr	w8, [sp, #2700]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #2712]
	str	w8, [x9]
LBB1_74:
	ldr	w8, [sp, #2480]
	cbnz	w8, LBB1_82
; %bb.75:
	ldr	w8, [sp, #2468]
	cbnz	w8, LBB1_77
; %bb.76:
	ldr	w8, [sp, #2488]
	str	w8, [sp, #2696]
	str	wzr, [sp, #2692]
	str	wzr, [sp, #2688]
	ldr	w8, [sp, #2696]
	ldr	w9, [sp, #2692]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2688]
	add	w8, w8, w9
	str	w8, [sp, #2508]
	b	LBB1_122
LBB1_77:
	ldr	w8, [sp, #2468]
	str	w8, [sp, #2676]
	add	x8, sp, #2480
	str	x8, [sp, #2664]
	add	x8, sp, #2468
	str	x8, [sp, #2656]
	ldr	w8, [sp, #2676]
	str	w8, [sp, #2684]
	str	wzr, [sp, #2680]
	ldr	w8, [sp, #2684]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_79
; %bb.78:
	ldr	w8, [sp, #2680]
	add	w8, w8, #16
	str	w8, [sp, #2680]
	ldr	w8, [sp, #2684]
	lsl	w8, w8, #16
	str	w8, [sp, #2684]
LBB1_79:
	ldr	w8, [sp, #2684]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_81
; %bb.80:
	ldr	w8, [sp, #2680]
	add	w8, w8, #8
	str	w8, [sp, #2680]
	ldr	w8, [sp, #2684]
	lsl	w8, w8, #8
	str	w8, [sp, #2684]
LBB1_81:                                ; %countLeadingZeros32.exit77
	ldr	w8, [sp, #2684]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #2680]
	add	w8, w9, w8
	str	w8, [sp, #2680]
	ldr	w8, [sp, #2680]
	sub	w8, w8, #8
	str	w8, [sp, #2652]
	ldr	w8, [sp, #2676]
	ldr	w9, [sp, #2652]
	lsl	w8, w8, w9
	ldr	x9, [sp, #2656]
	str	w8, [x9]
	ldr	w8, [sp, #2652]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #2664]
	str	w8, [x9]
LBB1_82:
	ldr	w8, [sp, #2484]
	ldr	w9, [sp, #2480]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #2476]
	ldr	w8, [sp, #2472]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #2472]
	ldr	w8, [sp, #2468]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #2468]
	ldr	w8, [sp, #2472]
	ldr	w9, [sp, #2468]
	str	w8, [sp, #2648]
	str	w9, [sp, #2644]
	add	x8, sp, #2464
	str	x8, [sp, #2632]
	add	x8, sp, #2460
	str	x8, [sp, #2624]
	ldr	w8, [sp, #2648]
	strh	w8, [sp, #2620]
	ldr	w8, [sp, #2648]
	lsr	w8, w8, #16
	strh	w8, [sp, #2622]
	ldr	w8, [sp, #2644]
	strh	w8, [sp, #2616]
	ldr	w8, [sp, #2644]
	lsr	w8, w8, #16
	strh	w8, [sp, #2618]
	ldrh	w8, [sp, #2620]
	ldrh	w9, [sp, #2616]
	mul	w8, w8, w9
	str	w8, [sp, #2600]
	ldrh	w8, [sp, #2620]
	ldrh	w9, [sp, #2618]
	mul	w8, w8, w9
	str	w8, [sp, #2608]
	ldrh	w8, [sp, #2622]
	ldrh	w9, [sp, #2616]
	mul	w8, w8, w9
	str	w8, [sp, #2604]
	ldrh	w8, [sp, #2622]
	ldrh	w9, [sp, #2618]
	mul	w8, w8, w9
	str	w8, [sp, #2612]
	ldr	w8, [sp, #2604]
	ldr	w9, [sp, #2608]
	add	w8, w9, w8
	str	w8, [sp, #2608]
	ldr	w8, [sp, #2608]
	ldr	w9, [sp, #2604]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2608]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #2612]
	add	w8, w9, w8
	str	w8, [sp, #2612]
	ldr	w8, [sp, #2608]
	lsl	w8, w8, #16
	str	w8, [sp, #2608]
	ldr	w8, [sp, #2608]
	ldr	w9, [sp, #2600]
	add	w8, w9, w8
	str	w8, [sp, #2600]
	ldr	w8, [sp, #2600]
	ldr	w9, [sp, #2608]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2612]
	add	w8, w9, w8
	str	w8, [sp, #2612]
	ldr	w8, [sp, #2600]
	ldr	x9, [sp, #2624]
	str	w8, [x9]
	ldr	w8, [sp, #2612]
	ldr	x9, [sp, #2632]
	str	w8, [x9]
	ldr	w8, [sp, #2460]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #2464]
	orr	w8, w9, w8
	str	w8, [sp, #2464]
	ldr	w8, [sp, #2464]
	cmp	wzr, w8, lsl #1
	b.gt	LBB1_84
; %bb.83:
	ldr	w8, [sp, #2464]
	lsl	w8, w8, #1
	str	w8, [sp, #2464]
	ldr	w8, [sp, #2476]
	sub	w8, w8, #1
	str	w8, [sp, #2476]
LBB1_84:
	ldr	w8, [sp, #2488]
	ldr	w9, [sp, #2476]
	ldr	w10, [sp, #2464]
	str	w8, [sp, #2540]
	str	w9, [sp, #2536]
	str	w10, [sp, #2532]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #2528]
	ldr	w8, [sp, #2528]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2524]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #2520]
	ldr	w8, [sp, #2524]
	cbnz	w8, LBB1_96
; %bb.85:
	ldr	w8, [sp, #2528]
	cmp	w8, #1
	b.ne	LBB1_87
; %bb.86:
	str	wzr, [sp, #2520]
	b	LBB1_95
LBB1_87:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #2520]
	ldr	w8, [sp, #2540]
	cbz	w8, LBB1_91
; %bb.88:
	ldr	w8, [sp, #2528]
	cmp	w8, #3
	b.ne	LBB1_90
; %bb.89:
	str	wzr, [sp, #2520]
LBB1_90:
	b	LBB1_94
LBB1_91:
	ldr	w8, [sp, #2528]
	cmp	w8, #2
	b.ne	LBB1_93
; %bb.92:
	str	wzr, [sp, #2520]
LBB1_93:
	b	LBB1_94
LBB1_94:
	b	LBB1_95
LBB1_95:
	b	LBB1_96
LBB1_96:
	ldr	w8, [sp, #2532]
	and	w8, w8, #0x7f
	str	w8, [sp, #2516]
	ldr	w8, [sp, #2536]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB1_116
; %bb.97:
	ldr	w8, [sp, #2536]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB1_100
; %bb.98:
	ldr	w8, [sp, #2536]
	cmp	w8, #253
	b.ne	LBB1_101
; %bb.99:
	ldr	w8, [sp, #2532]
	ldr	w9, [sp, #2520]
	add	w8, w8, w9
	tbz	w8, #31, LBB1_101
LBB1_100:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #2596]
	ldr	w8, [sp, #2596]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #2540]
	str	w8, [sp, #2592]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2588]
	str	wzr, [sp, #2584]
	ldr	w8, [sp, #2592]
	ldr	w9, [sp, #2588]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2584]
	add	w8, w8, w9
	ldr	w9, [sp, #2520]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #2544]
	b	LBB1_121
LBB1_101:
	ldr	w8, [sp, #2536]
	tbz	w8, #31, LBB1_115
; %bb.102:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB1_105
; %bb.103:
	ldr	w9, [sp, #2536]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB1_105
; %bb.104:
	ldr	w8, [sp, #2532]
	ldr	w9, [sp, #2520]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB1_105:
	and	w8, w8, #0x1
	str	w8, [sp, #2512]
	ldr	w8, [sp, #2532]
	ldr	w9, [sp, #2536]
	neg	w9, w9
	str	w8, [sp, #2580]
	str	w9, [sp, #2576]
	add	x8, sp, #2532
	str	x8, [sp, #2568]
	ldr	w8, [sp, #2576]
	cbnz	w8, LBB1_107
; %bb.106:
	ldr	w8, [sp, #2580]
	str	w8, [sp, #2564]
	b	LBB1_111
LBB1_107:
	ldr	w8, [sp, #2576]
	cmp	w8, #32
	b.ge	LBB1_109
; %bb.108:
	ldr	w8, [sp, #2580]
	ldr	w9, [sp, #2576]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2580]
	ldr	w10, [sp, #2576]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2564]
	b	LBB1_110
LBB1_109:
	ldr	w8, [sp, #2580]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2564]
LBB1_110:
	b	LBB1_111
LBB1_111:                               ; %shift32RightJamming.exit76
	ldr	w8, [sp, #2564]
	ldr	x9, [sp, #2568]
	str	w8, [x9]
	str	wzr, [sp, #2536]
	ldr	w8, [sp, #2532]
	and	w8, w8, #0x7f
	str	w8, [sp, #2516]
	ldr	w8, [sp, #2512]
	cbz	w8, LBB1_114
; %bb.112:
	ldr	w8, [sp, #2516]
	cbz	w8, LBB1_114
; %bb.113:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #2560]
	ldr	w8, [sp, #2560]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_114:
	b	LBB1_115
LBB1_115:
	b	LBB1_116
LBB1_116:
	ldr	w8, [sp, #2516]
	cbz	w8, LBB1_118
; %bb.117:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_118:
	ldr	w8, [sp, #2532]
	ldr	w9, [sp, #2520]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #2532]
	ldr	w8, [sp, #2516]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #2524]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #2532]
	and	w8, w9, w8
	str	w8, [sp, #2532]
	ldr	w8, [sp, #2532]
	cbnz	w8, LBB1_120
; %bb.119:
	str	wzr, [sp, #2536]
LBB1_120:
	ldr	w8, [sp, #2540]
	ldr	w9, [sp, #2536]
	ldr	w10, [sp, #2532]
	str	w8, [sp, #2556]
	str	w9, [sp, #2552]
	str	w10, [sp, #2548]
	ldr	w8, [sp, #2556]
	ldr	w9, [sp, #2552]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2548]
	add	w8, w8, w9
	str	w8, [sp, #2544]
LBB1_121:                               ; %roundAndPackFloat32.exit75
	ldr	w8, [sp, #2544]
	str	w8, [sp, #2508]
LBB1_122:                               ; %float32_mul.exit74
	ldr	w8, [sp, #2508]
	fmov	s0, w8
	ldr	x8, [sp, #16]
	ldr	s1, [x8, #4]
	ldr	x8, [sp, #8]
	ldr	s2, [x8, #4]
	fmov	w8, s1
	fmov	w9, s2
	str	w8, [sp, #2064]
	str	w9, [sp, #2060]
	ldr	w8, [sp, #2064]
	str	w8, [sp, #2456]
	ldr	w8, [sp, #2456]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2032]
	ldr	w8, [sp, #2064]
	str	w8, [sp, #2452]
	ldr	w8, [sp, #2452]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2044]
	ldr	w8, [sp, #2064]
	str	w8, [sp, #2448]
	ldr	w8, [sp, #2448]
	lsr	w8, w8, #31
	str	w8, [sp, #2056]
	ldr	w8, [sp, #2060]
	str	w8, [sp, #2444]
	ldr	w8, [sp, #2444]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2028]
	ldr	w8, [sp, #2060]
	str	w8, [sp, #2440]
	ldr	w8, [sp, #2440]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2040]
	ldr	w8, [sp, #2060]
	str	w8, [sp, #2436]
	ldr	w8, [sp, #2436]
	lsr	w8, w8, #31
	str	w8, [sp, #2052]
	ldr	w8, [sp, #2056]
	ldr	w9, [sp, #2052]
	eor	w8, w8, w9
	str	w8, [sp, #2048]
	ldr	w8, [sp, #2044]
	cmp	w8, #255
	b.ne	LBB1_156
; %bb.123:
	ldr	w8, [sp, #2032]
	cbnz	w8, LBB1_126
; %bb.124:
	ldr	w8, [sp, #2040]
	cmp	w8, #255
	b.ne	LBB1_153
; %bb.125:
	ldr	w8, [sp, #2028]
	cbz	w8, LBB1_153
LBB1_126:
	ldr	w8, [sp, #2064]
	ldr	w9, [sp, #2060]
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
	b.ne	LBB1_128
; %bb.127:
	ldr	w8, [sp, #2428]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_128:                               ; %float32_is_signaling_nan.exit73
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
	b.ne	LBB1_130
; %bb.129:
	ldr	w8, [sp, #2420]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_130:                               ; %float32_is_signaling_nan.exit72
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
	cbz	w8, LBB1_132
; %bb.131:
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
LBB1_132:
	ldr	w8, [sp, #2396]
	cbz	w8, LBB1_139
; %bb.133:
	ldr	w8, [sp, #2388]
	cbz	w8, LBB1_135
; %bb.134:
	b	LBB1_143
LBB1_135:
	ldr	w8, [sp, #2392]
	cbz	w8, LBB1_137
; %bb.136:
	ldr	w8, [sp, #2404]
	b	LBB1_138
LBB1_137:
	ldr	w8, [sp, #2408]
LBB1_138:
	str	w8, [sp, #2412]
	b	LBB1_152
LBB1_139:
	ldr	w8, [sp, #2400]
	cbz	w8, LBB1_151
; %bb.140:
	ldr	w8, [sp, #2388]
	ldr	w9, [sp, #2392]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_142
; %bb.141:
	ldr	w8, [sp, #2408]
	str	w8, [sp, #2412]
	b	LBB1_152
LBB1_142:
	b	LBB1_143
LBB1_143:
	ldr	w8, [sp, #2408]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2404]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_145
; %bb.144:
	ldr	w8, [sp, #2404]
	str	w8, [sp, #2412]
	b	LBB1_152
LBB1_145:
	ldr	w8, [sp, #2404]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2408]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_147
; %bb.146:
	ldr	w8, [sp, #2408]
	str	w8, [sp, #2412]
	b	LBB1_152
LBB1_147:
	ldr	w8, [sp, #2408]
	ldr	w9, [sp, #2404]
	cmp	w8, w9
	b.hs	LBB1_149
; %bb.148:
	ldr	w8, [sp, #2408]
	b	LBB1_150
LBB1_149:
	ldr	w8, [sp, #2404]
LBB1_150:
	str	w8, [sp, #2412]
	b	LBB1_152
LBB1_151:
	ldr	w8, [sp, #2404]
	str	w8, [sp, #2412]
LBB1_152:                               ; %propagateFloat32NaN.exit71
	ldr	w8, [sp, #2412]
	str	w8, [sp, #2068]
	b	LBB1_244
LBB1_153:
	ldr	w8, [sp, #2040]
	ldr	w9, [sp, #2028]
	orr	w8, w8, w9
	cbnz	w8, LBB1_155
; %bb.154:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2384]
	ldr	w8, [sp, #2384]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #2068]
	b	LBB1_244
LBB1_155:
	ldr	w8, [sp, #2048]
	str	w8, [sp, #2380]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2376]
	str	wzr, [sp, #2372]
	ldr	w8, [sp, #2380]
	ldr	w9, [sp, #2376]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2372]
	add	w8, w8, w9
	str	w8, [sp, #2068]
	b	LBB1_244
LBB1_156:
	ldr	w8, [sp, #2040]
	cmp	w8, #255
	b.ne	LBB1_188
; %bb.157:
	ldr	w8, [sp, #2028]
	cbz	w8, LBB1_185
; %bb.158:
	ldr	w8, [sp, #2064]
	ldr	w9, [sp, #2060]
	str	w8, [sp, #2344]
	str	w9, [sp, #2340]
	ldr	w8, [sp, #2344]
	str	w8, [sp, #2368]
	ldr	w8, [sp, #2368]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2336]
	ldr	w8, [sp, #2344]
	str	w8, [sp, #2364]
	ldr	w8, [sp, #2364]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_160
; %bb.159:
	ldr	w8, [sp, #2364]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_160:                               ; %float32_is_signaling_nan.exit70
	and	w8, w8, #0x1
	str	w8, [sp, #2332]
	ldr	w8, [sp, #2340]
	str	w8, [sp, #2360]
	ldr	w8, [sp, #2360]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2328]
	ldr	w8, [sp, #2340]
	str	w8, [sp, #2356]
	ldr	w8, [sp, #2356]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_162
; %bb.161:
	ldr	w8, [sp, #2356]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_162:                               ; %float32_is_signaling_nan.exit69
	and	w8, w8, #0x1
	str	w8, [sp, #2324]
	ldr	w8, [sp, #2344]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2344]
	ldr	w8, [sp, #2340]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2340]
	ldr	w8, [sp, #2332]
	ldr	w9, [sp, #2324]
	orr	w8, w8, w9
	cbz	w8, LBB1_164
; %bb.163:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2352]
	ldr	w8, [sp, #2352]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_164:
	ldr	w8, [sp, #2332]
	cbz	w8, LBB1_171
; %bb.165:
	ldr	w8, [sp, #2324]
	cbz	w8, LBB1_167
; %bb.166:
	b	LBB1_175
LBB1_167:
	ldr	w8, [sp, #2328]
	cbz	w8, LBB1_169
; %bb.168:
	ldr	w8, [sp, #2340]
	b	LBB1_170
LBB1_169:
	ldr	w8, [sp, #2344]
LBB1_170:
	str	w8, [sp, #2348]
	b	LBB1_184
LBB1_171:
	ldr	w8, [sp, #2336]
	cbz	w8, LBB1_183
; %bb.172:
	ldr	w8, [sp, #2324]
	ldr	w9, [sp, #2328]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_174
; %bb.173:
	ldr	w8, [sp, #2344]
	str	w8, [sp, #2348]
	b	LBB1_184
LBB1_174:
	b	LBB1_175
LBB1_175:
	ldr	w8, [sp, #2344]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2340]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_177
; %bb.176:
	ldr	w8, [sp, #2340]
	str	w8, [sp, #2348]
	b	LBB1_184
LBB1_177:
	ldr	w8, [sp, #2340]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2344]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_179
; %bb.178:
	ldr	w8, [sp, #2344]
	str	w8, [sp, #2348]
	b	LBB1_184
LBB1_179:
	ldr	w8, [sp, #2344]
	ldr	w9, [sp, #2340]
	cmp	w8, w9
	b.hs	LBB1_181
; %bb.180:
	ldr	w8, [sp, #2344]
	b	LBB1_182
LBB1_181:
	ldr	w8, [sp, #2340]
LBB1_182:
	str	w8, [sp, #2348]
	b	LBB1_184
LBB1_183:
	ldr	w8, [sp, #2340]
	str	w8, [sp, #2348]
LBB1_184:                               ; %propagateFloat32NaN.exit68
	ldr	w8, [sp, #2348]
	str	w8, [sp, #2068]
	b	LBB1_244
LBB1_185:
	ldr	w8, [sp, #2044]
	ldr	w9, [sp, #2032]
	orr	w8, w8, w9
	cbnz	w8, LBB1_187
; %bb.186:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2320]
	ldr	w8, [sp, #2320]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #2068]
	b	LBB1_244
LBB1_187:
	ldr	w8, [sp, #2048]
	str	w8, [sp, #2316]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2312]
	str	wzr, [sp, #2308]
	ldr	w8, [sp, #2316]
	ldr	w9, [sp, #2312]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2308]
	add	w8, w8, w9
	str	w8, [sp, #2068]
	b	LBB1_244
LBB1_188:
	ldr	w8, [sp, #2044]
	cbnz	w8, LBB1_196
; %bb.189:
	ldr	w8, [sp, #2032]
	cbnz	w8, LBB1_191
; %bb.190:
	ldr	w8, [sp, #2048]
	str	w8, [sp, #2304]
	str	wzr, [sp, #2300]
	str	wzr, [sp, #2296]
	ldr	w8, [sp, #2304]
	ldr	w9, [sp, #2300]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2296]
	add	w8, w8, w9
	str	w8, [sp, #2068]
	b	LBB1_244
LBB1_191:
	ldr	w8, [sp, #2032]
	str	w8, [sp, #2284]
	add	x8, sp, #2044
	str	x8, [sp, #2272]
	add	x8, sp, #2032
	str	x8, [sp, #2264]
	ldr	w8, [sp, #2284]
	str	w8, [sp, #2292]
	str	wzr, [sp, #2288]
	ldr	w8, [sp, #2292]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_193
; %bb.192:
	ldr	w8, [sp, #2288]
	add	w8, w8, #16
	str	w8, [sp, #2288]
	ldr	w8, [sp, #2292]
	lsl	w8, w8, #16
	str	w8, [sp, #2292]
LBB1_193:
	ldr	w8, [sp, #2292]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_195
; %bb.194:
	ldr	w8, [sp, #2288]
	add	w8, w8, #8
	str	w8, [sp, #2288]
	ldr	w8, [sp, #2292]
	lsl	w8, w8, #8
	str	w8, [sp, #2292]
LBB1_195:                               ; %countLeadingZeros32.exit67
	ldr	w8, [sp, #2292]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #2288]
	add	w8, w9, w8
	str	w8, [sp, #2288]
	ldr	w8, [sp, #2288]
	sub	w8, w8, #8
	str	w8, [sp, #2260]
	ldr	w8, [sp, #2284]
	ldr	w9, [sp, #2260]
	lsl	w8, w8, w9
	ldr	x9, [sp, #2264]
	str	w8, [x9]
	ldr	w8, [sp, #2260]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #2272]
	str	w8, [x9]
LBB1_196:
	ldr	w8, [sp, #2040]
	cbnz	w8, LBB1_204
; %bb.197:
	ldr	w8, [sp, #2028]
	cbnz	w8, LBB1_199
; %bb.198:
	ldr	w8, [sp, #2048]
	str	w8, [sp, #2256]
	str	wzr, [sp, #2252]
	str	wzr, [sp, #2248]
	ldr	w8, [sp, #2256]
	ldr	w9, [sp, #2252]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2248]
	add	w8, w8, w9
	str	w8, [sp, #2068]
	b	LBB1_244
LBB1_199:
	ldr	w8, [sp, #2028]
	str	w8, [sp, #2236]
	add	x8, sp, #2040
	str	x8, [sp, #2224]
	add	x8, sp, #2028
	str	x8, [sp, #2216]
	ldr	w8, [sp, #2236]
	str	w8, [sp, #2244]
	str	wzr, [sp, #2240]
	ldr	w8, [sp, #2244]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_201
; %bb.200:
	ldr	w8, [sp, #2240]
	add	w8, w8, #16
	str	w8, [sp, #2240]
	ldr	w8, [sp, #2244]
	lsl	w8, w8, #16
	str	w8, [sp, #2244]
LBB1_201:
	ldr	w8, [sp, #2244]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_203
; %bb.202:
	ldr	w8, [sp, #2240]
	add	w8, w8, #8
	str	w8, [sp, #2240]
	ldr	w8, [sp, #2244]
	lsl	w8, w8, #8
	str	w8, [sp, #2244]
LBB1_203:                               ; %countLeadingZeros32.exit66
	ldr	w8, [sp, #2244]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #2240]
	add	w8, w9, w8
	str	w8, [sp, #2240]
	ldr	w8, [sp, #2240]
	sub	w8, w8, #8
	str	w8, [sp, #2212]
	ldr	w8, [sp, #2236]
	ldr	w9, [sp, #2212]
	lsl	w8, w8, w9
	ldr	x9, [sp, #2216]
	str	w8, [x9]
	ldr	w8, [sp, #2212]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #2224]
	str	w8, [x9]
LBB1_204:
	ldr	w8, [sp, #2044]
	ldr	w9, [sp, #2040]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #2036]
	ldr	w8, [sp, #2032]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #2032]
	ldr	w8, [sp, #2028]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #2028]
	ldr	w8, [sp, #2032]
	ldr	w9, [sp, #2028]
	str	w8, [sp, #2208]
	str	w9, [sp, #2204]
	add	x8, sp, #2024
	str	x8, [sp, #2192]
	add	x8, sp, #2020
	str	x8, [sp, #2184]
	ldr	w8, [sp, #2208]
	strh	w8, [sp, #2180]
	ldr	w8, [sp, #2208]
	lsr	w8, w8, #16
	strh	w8, [sp, #2182]
	ldr	w8, [sp, #2204]
	strh	w8, [sp, #2176]
	ldr	w8, [sp, #2204]
	lsr	w8, w8, #16
	strh	w8, [sp, #2178]
	ldrh	w8, [sp, #2180]
	ldrh	w9, [sp, #2176]
	mul	w8, w8, w9
	str	w8, [sp, #2160]
	ldrh	w8, [sp, #2180]
	ldrh	w9, [sp, #2178]
	mul	w8, w8, w9
	str	w8, [sp, #2168]
	ldrh	w8, [sp, #2182]
	ldrh	w9, [sp, #2176]
	mul	w8, w8, w9
	str	w8, [sp, #2164]
	ldrh	w8, [sp, #2182]
	ldrh	w9, [sp, #2178]
	mul	w8, w8, w9
	str	w8, [sp, #2172]
	ldr	w8, [sp, #2164]
	ldr	w9, [sp, #2168]
	add	w8, w9, w8
	str	w8, [sp, #2168]
	ldr	w8, [sp, #2168]
	ldr	w9, [sp, #2164]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2168]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #2172]
	add	w8, w9, w8
	str	w8, [sp, #2172]
	ldr	w8, [sp, #2168]
	lsl	w8, w8, #16
	str	w8, [sp, #2168]
	ldr	w8, [sp, #2168]
	ldr	w9, [sp, #2160]
	add	w8, w9, w8
	str	w8, [sp, #2160]
	ldr	w8, [sp, #2160]
	ldr	w9, [sp, #2168]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2172]
	add	w8, w9, w8
	str	w8, [sp, #2172]
	ldr	w8, [sp, #2160]
	ldr	x9, [sp, #2184]
	str	w8, [x9]
	ldr	w8, [sp, #2172]
	ldr	x9, [sp, #2192]
	str	w8, [x9]
	ldr	w8, [sp, #2020]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #2024]
	orr	w8, w9, w8
	str	w8, [sp, #2024]
	ldr	w8, [sp, #2024]
	cmp	wzr, w8, lsl #1
	b.gt	LBB1_206
; %bb.205:
	ldr	w8, [sp, #2024]
	lsl	w8, w8, #1
	str	w8, [sp, #2024]
	ldr	w8, [sp, #2036]
	sub	w8, w8, #1
	str	w8, [sp, #2036]
LBB1_206:
	ldr	w8, [sp, #2048]
	ldr	w9, [sp, #2036]
	ldr	w10, [sp, #2024]
	str	w8, [sp, #2100]
	str	w9, [sp, #2096]
	str	w10, [sp, #2092]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #2088]
	ldr	w8, [sp, #2088]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2084]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #2080]
	ldr	w8, [sp, #2084]
	cbnz	w8, LBB1_218
; %bb.207:
	ldr	w8, [sp, #2088]
	cmp	w8, #1
	b.ne	LBB1_209
; %bb.208:
	str	wzr, [sp, #2080]
	b	LBB1_217
LBB1_209:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #2080]
	ldr	w8, [sp, #2100]
	cbz	w8, LBB1_213
; %bb.210:
	ldr	w8, [sp, #2088]
	cmp	w8, #3
	b.ne	LBB1_212
; %bb.211:
	str	wzr, [sp, #2080]
LBB1_212:
	b	LBB1_216
LBB1_213:
	ldr	w8, [sp, #2088]
	cmp	w8, #2
	b.ne	LBB1_215
; %bb.214:
	str	wzr, [sp, #2080]
LBB1_215:
	b	LBB1_216
LBB1_216:
	b	LBB1_217
LBB1_217:
	b	LBB1_218
LBB1_218:
	ldr	w8, [sp, #2092]
	and	w8, w8, #0x7f
	str	w8, [sp, #2076]
	ldr	w8, [sp, #2096]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB1_238
; %bb.219:
	ldr	w8, [sp, #2096]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB1_222
; %bb.220:
	ldr	w8, [sp, #2096]
	cmp	w8, #253
	b.ne	LBB1_223
; %bb.221:
	ldr	w8, [sp, #2092]
	ldr	w9, [sp, #2080]
	add	w8, w8, w9
	tbz	w8, #31, LBB1_223
LBB1_222:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #2156]
	ldr	w8, [sp, #2156]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #2100]
	str	w8, [sp, #2152]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2148]
	str	wzr, [sp, #2144]
	ldr	w8, [sp, #2152]
	ldr	w9, [sp, #2148]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2144]
	add	w8, w8, w9
	ldr	w9, [sp, #2080]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #2104]
	b	LBB1_243
LBB1_223:
	ldr	w8, [sp, #2096]
	tbz	w8, #31, LBB1_237
; %bb.224:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB1_227
; %bb.225:
	ldr	w9, [sp, #2096]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB1_227
; %bb.226:
	ldr	w8, [sp, #2092]
	ldr	w9, [sp, #2080]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB1_227:
	and	w8, w8, #0x1
	str	w8, [sp, #2072]
	ldr	w8, [sp, #2092]
	ldr	w9, [sp, #2096]
	neg	w9, w9
	str	w8, [sp, #2140]
	str	w9, [sp, #2136]
	add	x8, sp, #2092
	str	x8, [sp, #2128]
	ldr	w8, [sp, #2136]
	cbnz	w8, LBB1_229
; %bb.228:
	ldr	w8, [sp, #2140]
	str	w8, [sp, #2124]
	b	LBB1_233
LBB1_229:
	ldr	w8, [sp, #2136]
	cmp	w8, #32
	b.ge	LBB1_231
; %bb.230:
	ldr	w8, [sp, #2140]
	ldr	w9, [sp, #2136]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2140]
	ldr	w10, [sp, #2136]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2124]
	b	LBB1_232
LBB1_231:
	ldr	w8, [sp, #2140]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2124]
LBB1_232:
	b	LBB1_233
LBB1_233:                               ; %shift32RightJamming.exit65
	ldr	w8, [sp, #2124]
	ldr	x9, [sp, #2128]
	str	w8, [x9]
	str	wzr, [sp, #2096]
	ldr	w8, [sp, #2092]
	and	w8, w8, #0x7f
	str	w8, [sp, #2076]
	ldr	w8, [sp, #2072]
	cbz	w8, LBB1_236
; %bb.234:
	ldr	w8, [sp, #2076]
	cbz	w8, LBB1_236
; %bb.235:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #2120]
	ldr	w8, [sp, #2120]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_236:
	b	LBB1_237
LBB1_237:
	b	LBB1_238
LBB1_238:
	ldr	w8, [sp, #2076]
	cbz	w8, LBB1_240
; %bb.239:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_240:
	ldr	w8, [sp, #2092]
	ldr	w9, [sp, #2080]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #2092]
	ldr	w8, [sp, #2076]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #2084]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #2092]
	and	w8, w9, w8
	str	w8, [sp, #2092]
	ldr	w8, [sp, #2092]
	cbnz	w8, LBB1_242
; %bb.241:
	str	wzr, [sp, #2096]
LBB1_242:
	ldr	w8, [sp, #2100]
	ldr	w9, [sp, #2096]
	ldr	w10, [sp, #2092]
	str	w8, [sp, #2116]
	str	w9, [sp, #2112]
	str	w10, [sp, #2108]
	ldr	w8, [sp, #2116]
	ldr	w9, [sp, #2112]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2108]
	add	w8, w8, w9
	str	w8, [sp, #2104]
LBB1_243:                               ; %roundAndPackFloat32.exit64
	ldr	w8, [sp, #2104]
	str	w8, [sp, #2068]
LBB1_244:                               ; %float32_mul.exit63
	ldr	w8, [sp, #2068]
	fmov	s1, w8
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #1252]
	str	w9, [sp, #1248]
	ldr	w8, [sp, #1252]
	str	w8, [sp, #2016]
	ldr	w8, [sp, #2016]
	lsr	w8, w8, #31
	str	w8, [sp, #1244]
	ldr	w8, [sp, #1248]
	str	w8, [sp, #2012]
	ldr	w8, [sp, #2012]
	lsr	w8, w8, #31
	str	w8, [sp, #1240]
	ldr	w8, [sp, #1244]
	ldr	w9, [sp, #1240]
	cmp	w8, w9
	b.ne	LBB1_402
; %bb.245:
	ldr	w8, [sp, #1252]
	ldr	w9, [sp, #1248]
	ldr	w10, [sp, #1244]
	str	w8, [sp, #1688]
	str	w9, [sp, #1684]
	str	w10, [sp, #1680]
	ldr	w8, [sp, #1688]
	str	w8, [sp, #2008]
	ldr	w8, [sp, #2008]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1664]
	ldr	w8, [sp, #1688]
	str	w8, [sp, #2004]
	ldr	w8, [sp, #2004]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1676]
	ldr	w8, [sp, #1684]
	str	w8, [sp, #2000]
	ldr	w8, [sp, #2000]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1660]
	ldr	w8, [sp, #1684]
	str	w8, [sp, #1996]
	ldr	w8, [sp, #1996]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1672]
	ldr	w8, [sp, #1676]
	ldr	w9, [sp, #1672]
	sub	w8, w8, w9
	str	w8, [sp, #1652]
	ldr	w8, [sp, #1664]
	lsl	w8, w8, #6
	str	w8, [sp, #1664]
	ldr	w8, [sp, #1660]
	lsl	w8, w8, #6
	str	w8, [sp, #1660]
	ldr	w8, [sp, #1652]
	cmp	wzr, w8
	b.ge	LBB1_286
; %bb.246:
	ldr	w8, [sp, #1676]
	cmp	w8, #255
	b.ne	LBB1_276
; %bb.247:
	ldr	w8, [sp, #1664]
	cbz	w8, LBB1_275
; %bb.248:
	ldr	w8, [sp, #1688]
	ldr	w9, [sp, #1684]
	str	w8, [sp, #1968]
	str	w9, [sp, #1964]
	ldr	w8, [sp, #1968]
	str	w8, [sp, #1992]
	ldr	w8, [sp, #1992]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1960]
	ldr	w8, [sp, #1968]
	str	w8, [sp, #1988]
	ldr	w8, [sp, #1988]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_250
; %bb.249:
	ldr	w8, [sp, #1988]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_250:                               ; %float32_is_signaling_nan.exit62
	and	w8, w8, #0x1
	str	w8, [sp, #1956]
	ldr	w8, [sp, #1964]
	str	w8, [sp, #1984]
	ldr	w8, [sp, #1984]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1952]
	ldr	w8, [sp, #1964]
	str	w8, [sp, #1980]
	ldr	w8, [sp, #1980]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_252
; %bb.251:
	ldr	w8, [sp, #1980]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_252:                               ; %float32_is_signaling_nan.exit61
	and	w8, w8, #0x1
	str	w8, [sp, #1948]
	ldr	w8, [sp, #1968]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1968]
	ldr	w8, [sp, #1964]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1964]
	ldr	w8, [sp, #1956]
	ldr	w9, [sp, #1948]
	orr	w8, w8, w9
	cbz	w8, LBB1_254
; %bb.253:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1976]
	ldr	w8, [sp, #1976]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_254:
	ldr	w8, [sp, #1956]
	cbz	w8, LBB1_261
; %bb.255:
	ldr	w8, [sp, #1948]
	cbz	w8, LBB1_257
; %bb.256:
	b	LBB1_265
LBB1_257:
	ldr	w8, [sp, #1952]
	cbz	w8, LBB1_259
; %bb.258:
	ldr	w8, [sp, #1964]
	b	LBB1_260
LBB1_259:
	ldr	w8, [sp, #1968]
LBB1_260:
	str	w8, [sp, #1972]
	b	LBB1_274
LBB1_261:
	ldr	w8, [sp, #1960]
	cbz	w8, LBB1_273
; %bb.262:
	ldr	w8, [sp, #1948]
	ldr	w9, [sp, #1952]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_264
; %bb.263:
	ldr	w8, [sp, #1968]
	str	w8, [sp, #1972]
	b	LBB1_274
LBB1_264:
	b	LBB1_265
LBB1_265:
	ldr	w8, [sp, #1968]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1964]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_267
; %bb.266:
	ldr	w8, [sp, #1964]
	str	w8, [sp, #1972]
	b	LBB1_274
LBB1_267:
	ldr	w8, [sp, #1964]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1968]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_269
; %bb.268:
	ldr	w8, [sp, #1968]
	str	w8, [sp, #1972]
	b	LBB1_274
LBB1_269:
	ldr	w8, [sp, #1968]
	ldr	w9, [sp, #1964]
	cmp	w8, w9
	b.hs	LBB1_271
; %bb.270:
	ldr	w8, [sp, #1968]
	b	LBB1_272
LBB1_271:
	ldr	w8, [sp, #1964]
LBB1_272:
	str	w8, [sp, #1972]
	b	LBB1_274
LBB1_273:
	ldr	w8, [sp, #1964]
	str	w8, [sp, #1972]
LBB1_274:                               ; %propagateFloat32NaN.exit60
	ldr	w8, [sp, #1972]
	str	w8, [sp, #1692]
	b	LBB1_401
LBB1_275:
	ldr	w8, [sp, #1688]
	str	w8, [sp, #1692]
	b	LBB1_401
LBB1_276:
	ldr	w8, [sp, #1672]
	cbnz	w8, LBB1_278
; %bb.277:
	ldr	w8, [sp, #1652]
	sub	w8, w8, #1
	str	w8, [sp, #1652]
	b	LBB1_279
LBB1_278:
	ldr	w8, [sp, #1660]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1660]
LBB1_279:
	ldr	w8, [sp, #1660]
	ldr	w9, [sp, #1652]
	str	w8, [sp, #1944]
	str	w9, [sp, #1940]
	add	x8, sp, #1660
	str	x8, [sp, #1928]
	ldr	w8, [sp, #1940]
	cbnz	w8, LBB1_281
; %bb.280:
	ldr	w8, [sp, #1944]
	str	w8, [sp, #1924]
	b	LBB1_285
LBB1_281:
	ldr	w8, [sp, #1940]
	cmp	w8, #32
	b.ge	LBB1_283
; %bb.282:
	ldr	w8, [sp, #1944]
	ldr	w9, [sp, #1940]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1944]
	ldr	w10, [sp, #1940]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1924]
	b	LBB1_284
LBB1_283:
	ldr	w8, [sp, #1944]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1924]
LBB1_284:
	b	LBB1_285
LBB1_285:                               ; %shift32RightJamming.exit59
	ldr	w8, [sp, #1924]
	ldr	x9, [sp, #1928]
	str	w8, [x9]
	ldr	w8, [sp, #1676]
	str	w8, [sp, #1668]
	b	LBB1_360
LBB1_286:
	ldr	w8, [sp, #1652]
	tbz	w8, #31, LBB1_327
; %bb.287:
	ldr	w8, [sp, #1672]
	cmp	w8, #255
	b.ne	LBB1_317
; %bb.288:
	ldr	w8, [sp, #1660]
	cbz	w8, LBB1_316
; %bb.289:
	ldr	w8, [sp, #1688]
	ldr	w9, [sp, #1684]
	str	w8, [sp, #1896]
	str	w9, [sp, #1892]
	ldr	w8, [sp, #1896]
	str	w8, [sp, #1920]
	ldr	w8, [sp, #1920]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1888]
	ldr	w8, [sp, #1896]
	str	w8, [sp, #1916]
	ldr	w8, [sp, #1916]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_291
; %bb.290:
	ldr	w8, [sp, #1916]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_291:                               ; %float32_is_signaling_nan.exit58
	and	w8, w8, #0x1
	str	w8, [sp, #1884]
	ldr	w8, [sp, #1892]
	str	w8, [sp, #1912]
	ldr	w8, [sp, #1912]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1880]
	ldr	w8, [sp, #1892]
	str	w8, [sp, #1908]
	ldr	w8, [sp, #1908]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_293
; %bb.292:
	ldr	w8, [sp, #1908]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_293:                               ; %float32_is_signaling_nan.exit57
	and	w8, w8, #0x1
	str	w8, [sp, #1876]
	ldr	w8, [sp, #1896]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1896]
	ldr	w8, [sp, #1892]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1892]
	ldr	w8, [sp, #1884]
	ldr	w9, [sp, #1876]
	orr	w8, w8, w9
	cbz	w8, LBB1_295
; %bb.294:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1904]
	ldr	w8, [sp, #1904]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_295:
	ldr	w8, [sp, #1884]
	cbz	w8, LBB1_302
; %bb.296:
	ldr	w8, [sp, #1876]
	cbz	w8, LBB1_298
; %bb.297:
	b	LBB1_306
LBB1_298:
	ldr	w8, [sp, #1880]
	cbz	w8, LBB1_300
; %bb.299:
	ldr	w8, [sp, #1892]
	b	LBB1_301
LBB1_300:
	ldr	w8, [sp, #1896]
LBB1_301:
	str	w8, [sp, #1900]
	b	LBB1_315
LBB1_302:
	ldr	w8, [sp, #1888]
	cbz	w8, LBB1_314
; %bb.303:
	ldr	w8, [sp, #1876]
	ldr	w9, [sp, #1880]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_305
; %bb.304:
	ldr	w8, [sp, #1896]
	str	w8, [sp, #1900]
	b	LBB1_315
LBB1_305:
	b	LBB1_306
LBB1_306:
	ldr	w8, [sp, #1896]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1892]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_308
; %bb.307:
	ldr	w8, [sp, #1892]
	str	w8, [sp, #1900]
	b	LBB1_315
LBB1_308:
	ldr	w8, [sp, #1892]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1896]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_310
; %bb.309:
	ldr	w8, [sp, #1896]
	str	w8, [sp, #1900]
	b	LBB1_315
LBB1_310:
	ldr	w8, [sp, #1896]
	ldr	w9, [sp, #1892]
	cmp	w8, w9
	b.hs	LBB1_312
; %bb.311:
	ldr	w8, [sp, #1896]
	b	LBB1_313
LBB1_312:
	ldr	w8, [sp, #1892]
LBB1_313:
	str	w8, [sp, #1900]
	b	LBB1_315
LBB1_314:
	ldr	w8, [sp, #1892]
	str	w8, [sp, #1900]
LBB1_315:                               ; %propagateFloat32NaN.exit56
	ldr	w8, [sp, #1900]
	str	w8, [sp, #1692]
	b	LBB1_401
LBB1_316:
	ldr	w8, [sp, #1680]
	str	w8, [sp, #1872]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1868]
	str	wzr, [sp, #1864]
	ldr	w8, [sp, #1872]
	ldr	w9, [sp, #1868]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1864]
	add	w8, w8, w9
	str	w8, [sp, #1692]
	b	LBB1_401
LBB1_317:
	ldr	w8, [sp, #1676]
	cbnz	w8, LBB1_319
; %bb.318:
	ldr	w8, [sp, #1652]
	add	w8, w8, #1
	str	w8, [sp, #1652]
	b	LBB1_320
LBB1_319:
	ldr	w8, [sp, #1664]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1664]
LBB1_320:
	ldr	w8, [sp, #1664]
	ldr	w9, [sp, #1652]
	neg	w9, w9
	str	w8, [sp, #1860]
	str	w9, [sp, #1856]
	add	x8, sp, #1664
	str	x8, [sp, #1848]
	ldr	w8, [sp, #1856]
	cbnz	w8, LBB1_322
; %bb.321:
	ldr	w8, [sp, #1860]
	str	w8, [sp, #1844]
	b	LBB1_326
LBB1_322:
	ldr	w8, [sp, #1856]
	cmp	w8, #32
	b.ge	LBB1_324
; %bb.323:
	ldr	w8, [sp, #1860]
	ldr	w9, [sp, #1856]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1860]
	ldr	w10, [sp, #1856]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1844]
	b	LBB1_325
LBB1_324:
	ldr	w8, [sp, #1860]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1844]
LBB1_325:
	b	LBB1_326
LBB1_326:                               ; %shift32RightJamming.exit55
	ldr	w8, [sp, #1844]
	ldr	x9, [sp, #1848]
	str	w8, [x9]
	ldr	w8, [sp, #1672]
	str	w8, [sp, #1668]
	b	LBB1_360
LBB1_327:
	ldr	w8, [sp, #1676]
	cmp	w8, #255
	b.ne	LBB1_357
; %bb.328:
	ldr	w8, [sp, #1664]
	ldr	w9, [sp, #1660]
	orr	w8, w8, w9
	cbz	w8, LBB1_356
; %bb.329:
	ldr	w8, [sp, #1688]
	ldr	w9, [sp, #1684]
	str	w8, [sp, #1816]
	str	w9, [sp, #1812]
	ldr	w8, [sp, #1816]
	str	w8, [sp, #1840]
	ldr	w8, [sp, #1840]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1808]
	ldr	w8, [sp, #1816]
	str	w8, [sp, #1836]
	ldr	w8, [sp, #1836]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_331
; %bb.330:
	ldr	w8, [sp, #1836]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_331:                               ; %float32_is_signaling_nan.exit54
	and	w8, w8, #0x1
	str	w8, [sp, #1804]
	ldr	w8, [sp, #1812]
	str	w8, [sp, #1832]
	ldr	w8, [sp, #1832]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1800]
	ldr	w8, [sp, #1812]
	str	w8, [sp, #1828]
	ldr	w8, [sp, #1828]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_333
; %bb.332:
	ldr	w8, [sp, #1828]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_333:                               ; %float32_is_signaling_nan.exit53
	and	w8, w8, #0x1
	str	w8, [sp, #1796]
	ldr	w8, [sp, #1816]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1816]
	ldr	w8, [sp, #1812]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1812]
	ldr	w8, [sp, #1804]
	ldr	w9, [sp, #1796]
	orr	w8, w8, w9
	cbz	w8, LBB1_335
; %bb.334:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1824]
	ldr	w8, [sp, #1824]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_335:
	ldr	w8, [sp, #1804]
	cbz	w8, LBB1_342
; %bb.336:
	ldr	w8, [sp, #1796]
	cbz	w8, LBB1_338
; %bb.337:
	b	LBB1_346
LBB1_338:
	ldr	w8, [sp, #1800]
	cbz	w8, LBB1_340
; %bb.339:
	ldr	w8, [sp, #1812]
	b	LBB1_341
LBB1_340:
	ldr	w8, [sp, #1816]
LBB1_341:
	str	w8, [sp, #1820]
	b	LBB1_355
LBB1_342:
	ldr	w8, [sp, #1808]
	cbz	w8, LBB1_354
; %bb.343:
	ldr	w8, [sp, #1796]
	ldr	w9, [sp, #1800]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_345
; %bb.344:
	ldr	w8, [sp, #1816]
	str	w8, [sp, #1820]
	b	LBB1_355
LBB1_345:
	b	LBB1_346
LBB1_346:
	ldr	w8, [sp, #1816]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1812]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_348
; %bb.347:
	ldr	w8, [sp, #1812]
	str	w8, [sp, #1820]
	b	LBB1_355
LBB1_348:
	ldr	w8, [sp, #1812]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1816]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_350
; %bb.349:
	ldr	w8, [sp, #1816]
	str	w8, [sp, #1820]
	b	LBB1_355
LBB1_350:
	ldr	w8, [sp, #1816]
	ldr	w9, [sp, #1812]
	cmp	w8, w9
	b.hs	LBB1_352
; %bb.351:
	ldr	w8, [sp, #1816]
	b	LBB1_353
LBB1_352:
	ldr	w8, [sp, #1812]
LBB1_353:
	str	w8, [sp, #1820]
	b	LBB1_355
LBB1_354:
	ldr	w8, [sp, #1812]
	str	w8, [sp, #1820]
LBB1_355:                               ; %propagateFloat32NaN.exit52
	ldr	w8, [sp, #1820]
	str	w8, [sp, #1692]
	b	LBB1_401
LBB1_356:
	ldr	w8, [sp, #1688]
	str	w8, [sp, #1692]
	b	LBB1_401
LBB1_357:
	ldr	w8, [sp, #1676]
	cbnz	w8, LBB1_359
; %bb.358:
	ldr	w8, [sp, #1680]
	ldr	w9, [sp, #1664]
	ldr	w10, [sp, #1660]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #1792]
	str	wzr, [sp, #1788]
	str	w9, [sp, #1784]
	ldr	w8, [sp, #1792]
	ldr	w9, [sp, #1788]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1784]
	add	w8, w8, w9
	str	w8, [sp, #1692]
	b	LBB1_401
LBB1_359:
	ldr	w8, [sp, #1664]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #1660]
	add	w8, w8, w9
	str	w8, [sp, #1656]
	ldr	w8, [sp, #1676]
	str	w8, [sp, #1668]
	b	LBB1_363
LBB1_360:
	ldr	w8, [sp, #1664]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1664]
	ldr	w8, [sp, #1664]
	ldr	w9, [sp, #1660]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #1656]
	ldr	w8, [sp, #1668]
	sub	w8, w8, #1
	str	w8, [sp, #1668]
	ldr	w8, [sp, #1656]
	tbz	w8, #31, LBB1_362
; %bb.361:
	ldr	w8, [sp, #1664]
	ldr	w9, [sp, #1660]
	add	w8, w8, w9
	str	w8, [sp, #1656]
	ldr	w8, [sp, #1668]
	add	w8, w8, #1
	str	w8, [sp, #1668]
LBB1_362:
	b	LBB1_363
LBB1_363:
	ldr	w8, [sp, #1680]
	ldr	w9, [sp, #1668]
	ldr	w10, [sp, #1656]
	str	w8, [sp, #1724]
	str	w9, [sp, #1720]
	str	w10, [sp, #1716]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1712]
	ldr	w8, [sp, #1712]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1708]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1704]
	ldr	w8, [sp, #1708]
	cbnz	w8, LBB1_375
; %bb.364:
	ldr	w8, [sp, #1712]
	cmp	w8, #1
	b.ne	LBB1_366
; %bb.365:
	str	wzr, [sp, #1704]
	b	LBB1_374
LBB1_366:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1704]
	ldr	w8, [sp, #1724]
	cbz	w8, LBB1_370
; %bb.367:
	ldr	w8, [sp, #1712]
	cmp	w8, #3
	b.ne	LBB1_369
; %bb.368:
	str	wzr, [sp, #1704]
LBB1_369:
	b	LBB1_373
LBB1_370:
	ldr	w8, [sp, #1712]
	cmp	w8, #2
	b.ne	LBB1_372
; %bb.371:
	str	wzr, [sp, #1704]
LBB1_372:
	b	LBB1_373
LBB1_373:
	b	LBB1_374
LBB1_374:
	b	LBB1_375
LBB1_375:
	ldr	w8, [sp, #1716]
	and	w8, w8, #0x7f
	str	w8, [sp, #1700]
	ldr	w8, [sp, #1720]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB1_395
; %bb.376:
	ldr	w8, [sp, #1720]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB1_379
; %bb.377:
	ldr	w8, [sp, #1720]
	cmp	w8, #253
	b.ne	LBB1_380
; %bb.378:
	ldr	w8, [sp, #1716]
	ldr	w9, [sp, #1704]
	add	w8, w8, w9
	tbz	w8, #31, LBB1_380
LBB1_379:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1780]
	ldr	w8, [sp, #1780]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1724]
	str	w8, [sp, #1776]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1772]
	str	wzr, [sp, #1768]
	ldr	w8, [sp, #1776]
	ldr	w9, [sp, #1772]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1768]
	add	w8, w8, w9
	ldr	w9, [sp, #1704]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1728]
	b	LBB1_400
LBB1_380:
	ldr	w8, [sp, #1720]
	tbz	w8, #31, LBB1_394
; %bb.381:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB1_384
; %bb.382:
	ldr	w9, [sp, #1720]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB1_384
; %bb.383:
	ldr	w8, [sp, #1716]
	ldr	w9, [sp, #1704]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB1_384:
	and	w8, w8, #0x1
	str	w8, [sp, #1696]
	ldr	w8, [sp, #1716]
	ldr	w9, [sp, #1720]
	neg	w9, w9
	str	w8, [sp, #1764]
	str	w9, [sp, #1760]
	add	x8, sp, #1716
	str	x8, [sp, #1752]
	ldr	w8, [sp, #1760]
	cbnz	w8, LBB1_386
; %bb.385:
	ldr	w8, [sp, #1764]
	str	w8, [sp, #1748]
	b	LBB1_390
LBB1_386:
	ldr	w8, [sp, #1760]
	cmp	w8, #32
	b.ge	LBB1_388
; %bb.387:
	ldr	w8, [sp, #1764]
	ldr	w9, [sp, #1760]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1764]
	ldr	w10, [sp, #1760]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1748]
	b	LBB1_389
LBB1_388:
	ldr	w8, [sp, #1764]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1748]
LBB1_389:
	b	LBB1_390
LBB1_390:                               ; %shift32RightJamming.exit51
	ldr	w8, [sp, #1748]
	ldr	x9, [sp, #1752]
	str	w8, [x9]
	str	wzr, [sp, #1720]
	ldr	w8, [sp, #1716]
	and	w8, w8, #0x7f
	str	w8, [sp, #1700]
	ldr	w8, [sp, #1696]
	cbz	w8, LBB1_393
; %bb.391:
	ldr	w8, [sp, #1700]
	cbz	w8, LBB1_393
; %bb.392:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1744]
	ldr	w8, [sp, #1744]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_393:
	b	LBB1_394
LBB1_394:
	b	LBB1_395
LBB1_395:
	ldr	w8, [sp, #1700]
	cbz	w8, LBB1_397
; %bb.396:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_397:
	ldr	w8, [sp, #1716]
	ldr	w9, [sp, #1704]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1716]
	ldr	w8, [sp, #1700]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1708]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1716]
	and	w8, w9, w8
	str	w8, [sp, #1716]
	ldr	w8, [sp, #1716]
	cbnz	w8, LBB1_399
; %bb.398:
	str	wzr, [sp, #1720]
LBB1_399:
	ldr	w8, [sp, #1724]
	ldr	w9, [sp, #1720]
	ldr	w10, [sp, #1716]
	str	w8, [sp, #1740]
	str	w9, [sp, #1736]
	str	w10, [sp, #1732]
	ldr	w8, [sp, #1740]
	ldr	w9, [sp, #1736]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1732]
	add	w8, w8, w9
	str	w8, [sp, #1728]
LBB1_400:                               ; %roundAndPackFloat32.exit50
	ldr	w8, [sp, #1728]
	str	w8, [sp, #1692]
LBB1_401:                               ; %addFloat32Sigs.exit49
	ldr	w8, [sp, #1692]
	str	w8, [sp, #1256]
	b	LBB1_566
LBB1_402:
	ldr	w8, [sp, #1252]
	ldr	w9, [sp, #1248]
	ldr	w10, [sp, #1244]
	str	w8, [sp, #1296]
	str	w9, [sp, #1292]
	str	w10, [sp, #1288]
	ldr	w8, [sp, #1296]
	str	w8, [sp, #1648]
	ldr	w8, [sp, #1648]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1272]
	ldr	w8, [sp, #1296]
	str	w8, [sp, #1644]
	ldr	w8, [sp, #1644]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1284]
	ldr	w8, [sp, #1292]
	str	w8, [sp, #1640]
	ldr	w8, [sp, #1640]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1268]
	ldr	w8, [sp, #1292]
	str	w8, [sp, #1636]
	ldr	w8, [sp, #1636]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1280]
	ldr	w8, [sp, #1284]
	ldr	w9, [sp, #1280]
	sub	w8, w8, w9
	str	w8, [sp, #1260]
	ldr	w8, [sp, #1272]
	lsl	w8, w8, #7
	str	w8, [sp, #1272]
	ldr	w8, [sp, #1268]
	lsl	w8, w8, #7
	str	w8, [sp, #1268]
	ldr	w8, [sp, #1260]
	cmp	wzr, w8
	b.ge	LBB1_404
; %bb.403:
	ldr	w8, [sp, #1284]
	cmp	w8, #255
	b.eq	LBB1_483
	b	LBB1_512
LBB1_404:
	ldr	w8, [sp, #1260]
	tbz	w8, #31, LBB1_406
; %bb.405:
	ldr	w8, [sp, #1280]
	cmp	w8, #255
	b.eq	LBB1_443
	b	LBB1_472
LBB1_406:
	ldr	w8, [sp, #1284]
	cmp	w8, #255
	b.ne	LBB1_436
; %bb.407:
	ldr	w8, [sp, #1272]
	ldr	w9, [sp, #1268]
	orr	w8, w8, w9
	cbz	w8, LBB1_435
; %bb.408:
	ldr	w8, [sp, #1296]
	ldr	w9, [sp, #1292]
	str	w8, [sp, #1608]
	str	w9, [sp, #1604]
	ldr	w8, [sp, #1608]
	str	w8, [sp, #1632]
	ldr	w8, [sp, #1632]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1600]
	ldr	w8, [sp, #1608]
	str	w8, [sp, #1628]
	ldr	w8, [sp, #1628]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_410
; %bb.409:
	ldr	w8, [sp, #1628]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_410:                               ; %float32_is_signaling_nan.exit48
	and	w8, w8, #0x1
	str	w8, [sp, #1596]
	ldr	w8, [sp, #1604]
	str	w8, [sp, #1624]
	ldr	w8, [sp, #1624]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1592]
	ldr	w8, [sp, #1604]
	str	w8, [sp, #1620]
	ldr	w8, [sp, #1620]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_412
; %bb.411:
	ldr	w8, [sp, #1620]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_412:                               ; %float32_is_signaling_nan.exit47
	and	w8, w8, #0x1
	str	w8, [sp, #1588]
	ldr	w8, [sp, #1608]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1608]
	ldr	w8, [sp, #1604]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1604]
	ldr	w8, [sp, #1596]
	ldr	w9, [sp, #1588]
	orr	w8, w8, w9
	cbz	w8, LBB1_414
; %bb.413:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1616]
	ldr	w8, [sp, #1616]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_414:
	ldr	w8, [sp, #1596]
	cbz	w8, LBB1_421
; %bb.415:
	ldr	w8, [sp, #1588]
	cbz	w8, LBB1_417
; %bb.416:
	b	LBB1_425
LBB1_417:
	ldr	w8, [sp, #1592]
	cbz	w8, LBB1_419
; %bb.418:
	ldr	w8, [sp, #1604]
	b	LBB1_420
LBB1_419:
	ldr	w8, [sp, #1608]
LBB1_420:
	str	w8, [sp, #1612]
	b	LBB1_434
LBB1_421:
	ldr	w8, [sp, #1600]
	cbz	w8, LBB1_433
; %bb.422:
	ldr	w8, [sp, #1588]
	ldr	w9, [sp, #1592]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_424
; %bb.423:
	ldr	w8, [sp, #1608]
	str	w8, [sp, #1612]
	b	LBB1_434
LBB1_424:
	b	LBB1_425
LBB1_425:
	ldr	w8, [sp, #1608]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1604]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_427
; %bb.426:
	ldr	w8, [sp, #1604]
	str	w8, [sp, #1612]
	b	LBB1_434
LBB1_427:
	ldr	w8, [sp, #1604]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1608]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_429
; %bb.428:
	ldr	w8, [sp, #1608]
	str	w8, [sp, #1612]
	b	LBB1_434
LBB1_429:
	ldr	w8, [sp, #1608]
	ldr	w9, [sp, #1604]
	cmp	w8, w9
	b.hs	LBB1_431
; %bb.430:
	ldr	w8, [sp, #1608]
	b	LBB1_432
LBB1_431:
	ldr	w8, [sp, #1604]
LBB1_432:
	str	w8, [sp, #1612]
	b	LBB1_434
LBB1_433:
	ldr	w8, [sp, #1604]
	str	w8, [sp, #1612]
LBB1_434:                               ; %propagateFloat32NaN.exit46
	ldr	w8, [sp, #1612]
	str	w8, [sp, #1300]
	b	LBB1_565
LBB1_435:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1584]
	ldr	w8, [sp, #1584]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #1300]
	b	LBB1_565
LBB1_436:
	ldr	w8, [sp, #1284]
	cbnz	w8, LBB1_438
; %bb.437:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #1284]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #1280]
LBB1_438:
	ldr	w8, [sp, #1268]
	ldr	w9, [sp, #1272]
	cmp	w8, w9
	b.hs	LBB1_440
; %bb.439:
	b	LBB1_522
LBB1_440:
	ldr	w8, [sp, #1272]
	ldr	w9, [sp, #1268]
	cmp	w8, w9
	b.hs	LBB1_442
; %bb.441:
	b	LBB1_482
LBB1_442:
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1580]
	str	wzr, [sp, #1576]
	str	wzr, [sp, #1572]
	ldr	w8, [sp, #1580]
	ldr	w9, [sp, #1576]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1572]
	add	w8, w8, w9
	str	w8, [sp, #1300]
	b	LBB1_565
LBB1_443:
	ldr	w8, [sp, #1268]
	cbz	w8, LBB1_471
; %bb.444:
	ldr	w8, [sp, #1296]
	ldr	w9, [sp, #1292]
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
	b.ne	LBB1_446
; %bb.445:
	ldr	w8, [sp, #1564]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_446:                               ; %float32_is_signaling_nan.exit45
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
	b.ne	LBB1_448
; %bb.447:
	ldr	w8, [sp, #1556]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_448:                               ; %float32_is_signaling_nan.exit44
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
	cbz	w8, LBB1_450
; %bb.449:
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
LBB1_450:
	ldr	w8, [sp, #1532]
	cbz	w8, LBB1_457
; %bb.451:
	ldr	w8, [sp, #1524]
	cbz	w8, LBB1_453
; %bb.452:
	b	LBB1_461
LBB1_453:
	ldr	w8, [sp, #1528]
	cbz	w8, LBB1_455
; %bb.454:
	ldr	w8, [sp, #1540]
	b	LBB1_456
LBB1_455:
	ldr	w8, [sp, #1544]
LBB1_456:
	str	w8, [sp, #1548]
	b	LBB1_470
LBB1_457:
	ldr	w8, [sp, #1536]
	cbz	w8, LBB1_469
; %bb.458:
	ldr	w8, [sp, #1524]
	ldr	w9, [sp, #1528]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_460
; %bb.459:
	ldr	w8, [sp, #1544]
	str	w8, [sp, #1548]
	b	LBB1_470
LBB1_460:
	b	LBB1_461
LBB1_461:
	ldr	w8, [sp, #1544]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1540]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_463
; %bb.462:
	ldr	w8, [sp, #1540]
	str	w8, [sp, #1548]
	b	LBB1_470
LBB1_463:
	ldr	w8, [sp, #1540]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1544]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_465
; %bb.464:
	ldr	w8, [sp, #1544]
	str	w8, [sp, #1548]
	b	LBB1_470
LBB1_465:
	ldr	w8, [sp, #1544]
	ldr	w9, [sp, #1540]
	cmp	w8, w9
	b.hs	LBB1_467
; %bb.466:
	ldr	w8, [sp, #1544]
	b	LBB1_468
LBB1_467:
	ldr	w8, [sp, #1540]
LBB1_468:
	str	w8, [sp, #1548]
	b	LBB1_470
LBB1_469:
	ldr	w8, [sp, #1540]
	str	w8, [sp, #1548]
LBB1_470:                               ; %propagateFloat32NaN.exit43
	ldr	w8, [sp, #1548]
	str	w8, [sp, #1300]
	b	LBB1_565
LBB1_471:
	ldr	w8, [sp, #1288]
	eor	w8, w8, #0x1
	str	w8, [sp, #1520]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1516]
	str	wzr, [sp, #1512]
	ldr	w8, [sp, #1520]
	ldr	w9, [sp, #1516]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1512]
	add	w8, w8, w9
	str	w8, [sp, #1300]
	b	LBB1_565
LBB1_472:
	ldr	w8, [sp, #1284]
	cbnz	w8, LBB1_474
; %bb.473:
	ldr	w8, [sp, #1260]
	add	w8, w8, #1
	str	w8, [sp, #1260]
	b	LBB1_475
LBB1_474:
	ldr	w8, [sp, #1272]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1272]
LBB1_475:
	ldr	w8, [sp, #1272]
	ldr	w9, [sp, #1260]
	neg	w9, w9
	str	w8, [sp, #1508]
	str	w9, [sp, #1504]
	add	x8, sp, #1272
	str	x8, [sp, #1496]
	ldr	w8, [sp, #1504]
	cbnz	w8, LBB1_477
; %bb.476:
	ldr	w8, [sp, #1508]
	str	w8, [sp, #1492]
	b	LBB1_481
LBB1_477:
	ldr	w8, [sp, #1504]
	cmp	w8, #32
	b.ge	LBB1_479
; %bb.478:
	ldr	w8, [sp, #1508]
	ldr	w9, [sp, #1504]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1508]
	ldr	w10, [sp, #1504]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1492]
	b	LBB1_480
LBB1_479:
	ldr	w8, [sp, #1508]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1492]
LBB1_480:
	b	LBB1_481
LBB1_481:                               ; %shift32RightJamming.exit42
	ldr	w8, [sp, #1492]
	ldr	x9, [sp, #1496]
	str	w8, [x9]
	ldr	w8, [sp, #1268]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1268]
LBB1_482:
	ldr	w8, [sp, #1268]
	ldr	w9, [sp, #1272]
	sub	w8, w8, w9
	str	w8, [sp, #1264]
	ldr	w8, [sp, #1280]
	str	w8, [sp, #1276]
	ldr	w8, [sp, #1288]
	eor	w8, w8, #0x1
	str	w8, [sp, #1288]
	b	LBB1_523
LBB1_483:
	ldr	w8, [sp, #1272]
	cbz	w8, LBB1_511
; %bb.484:
	ldr	w8, [sp, #1296]
	ldr	w9, [sp, #1292]
	str	w8, [sp, #1464]
	str	w9, [sp, #1460]
	ldr	w8, [sp, #1464]
	str	w8, [sp, #1488]
	ldr	w8, [sp, #1488]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1456]
	ldr	w8, [sp, #1464]
	str	w8, [sp, #1484]
	ldr	w8, [sp, #1484]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_486
; %bb.485:
	ldr	w8, [sp, #1484]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_486:                               ; %float32_is_signaling_nan.exit41
	and	w8, w8, #0x1
	str	w8, [sp, #1452]
	ldr	w8, [sp, #1460]
	str	w8, [sp, #1480]
	ldr	w8, [sp, #1480]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1448]
	ldr	w8, [sp, #1460]
	str	w8, [sp, #1476]
	ldr	w8, [sp, #1476]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_488
; %bb.487:
	ldr	w8, [sp, #1476]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_488:                               ; %float32_is_signaling_nan.exit40
	and	w8, w8, #0x1
	str	w8, [sp, #1444]
	ldr	w8, [sp, #1464]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1464]
	ldr	w8, [sp, #1460]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1460]
	ldr	w8, [sp, #1452]
	ldr	w9, [sp, #1444]
	orr	w8, w8, w9
	cbz	w8, LBB1_490
; %bb.489:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1472]
	ldr	w8, [sp, #1472]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_490:
	ldr	w8, [sp, #1452]
	cbz	w8, LBB1_497
; %bb.491:
	ldr	w8, [sp, #1444]
	cbz	w8, LBB1_493
; %bb.492:
	b	LBB1_501
LBB1_493:
	ldr	w8, [sp, #1448]
	cbz	w8, LBB1_495
; %bb.494:
	ldr	w8, [sp, #1460]
	b	LBB1_496
LBB1_495:
	ldr	w8, [sp, #1464]
LBB1_496:
	str	w8, [sp, #1468]
	b	LBB1_510
LBB1_497:
	ldr	w8, [sp, #1456]
	cbz	w8, LBB1_509
; %bb.498:
	ldr	w8, [sp, #1444]
	ldr	w9, [sp, #1448]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_500
; %bb.499:
	ldr	w8, [sp, #1464]
	str	w8, [sp, #1468]
	b	LBB1_510
LBB1_500:
	b	LBB1_501
LBB1_501:
	ldr	w8, [sp, #1464]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1460]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_503
; %bb.502:
	ldr	w8, [sp, #1460]
	str	w8, [sp, #1468]
	b	LBB1_510
LBB1_503:
	ldr	w8, [sp, #1460]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1464]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_505
; %bb.504:
	ldr	w8, [sp, #1464]
	str	w8, [sp, #1468]
	b	LBB1_510
LBB1_505:
	ldr	w8, [sp, #1464]
	ldr	w9, [sp, #1460]
	cmp	w8, w9
	b.hs	LBB1_507
; %bb.506:
	ldr	w8, [sp, #1464]
	b	LBB1_508
LBB1_507:
	ldr	w8, [sp, #1460]
LBB1_508:
	str	w8, [sp, #1468]
	b	LBB1_510
LBB1_509:
	ldr	w8, [sp, #1460]
	str	w8, [sp, #1468]
LBB1_510:                               ; %propagateFloat32NaN.exit39
	ldr	w8, [sp, #1468]
	str	w8, [sp, #1300]
	b	LBB1_565
LBB1_511:
	ldr	w8, [sp, #1296]
	str	w8, [sp, #1300]
	b	LBB1_565
LBB1_512:
	ldr	w8, [sp, #1280]
	cbnz	w8, LBB1_514
; %bb.513:
	ldr	w8, [sp, #1260]
	sub	w8, w8, #1
	str	w8, [sp, #1260]
	b	LBB1_515
LBB1_514:
	ldr	w8, [sp, #1268]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1268]
LBB1_515:
	ldr	w8, [sp, #1268]
	ldr	w9, [sp, #1260]
	str	w8, [sp, #1440]
	str	w9, [sp, #1436]
	add	x8, sp, #1268
	str	x8, [sp, #1424]
	ldr	w8, [sp, #1436]
	cbnz	w8, LBB1_517
; %bb.516:
	ldr	w8, [sp, #1440]
	str	w8, [sp, #1420]
	b	LBB1_521
LBB1_517:
	ldr	w8, [sp, #1436]
	cmp	w8, #32
	b.ge	LBB1_519
; %bb.518:
	ldr	w8, [sp, #1440]
	ldr	w9, [sp, #1436]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1440]
	ldr	w10, [sp, #1436]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1420]
	b	LBB1_520
LBB1_519:
	ldr	w8, [sp, #1440]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1420]
LBB1_520:
	b	LBB1_521
LBB1_521:                               ; %shift32RightJamming.exit38
	ldr	w8, [sp, #1420]
	ldr	x9, [sp, #1424]
	str	w8, [x9]
	ldr	w8, [sp, #1272]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1272]
LBB1_522:
	ldr	w8, [sp, #1272]
	ldr	w9, [sp, #1268]
	sub	w8, w8, w9
	str	w8, [sp, #1264]
	ldr	w8, [sp, #1284]
	str	w8, [sp, #1276]
LBB1_523:
	ldr	w8, [sp, #1276]
	sub	w8, w8, #1
	str	w8, [sp, #1276]
	ldr	w8, [sp, #1288]
	ldr	w9, [sp, #1276]
	ldr	w10, [sp, #1264]
	str	w8, [sp, #1316]
	str	w9, [sp, #1312]
	str	w10, [sp, #1308]
	ldr	w8, [sp, #1308]
	str	w8, [sp, #1416]
	str	wzr, [sp, #1412]
	ldr	w8, [sp, #1416]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_525
; %bb.524:
	ldr	w8, [sp, #1412]
	add	w8, w8, #16
	str	w8, [sp, #1412]
	ldr	w8, [sp, #1416]
	lsl	w8, w8, #16
	str	w8, [sp, #1416]
LBB1_525:
	ldr	w8, [sp, #1416]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_527
; %bb.526:
	ldr	w8, [sp, #1412]
	add	w8, w8, #8
	str	w8, [sp, #1412]
	ldr	w8, [sp, #1416]
	lsl	w8, w8, #8
	str	w8, [sp, #1416]
LBB1_527:                               ; %countLeadingZeros32.exit37
	ldr	w8, [sp, #1416]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1412]
	add	w8, w9, w8
	str	w8, [sp, #1412]
	ldr	w8, [sp, #1412]
	sub	w8, w8, #1
	str	w8, [sp, #1304]
	ldr	w8, [sp, #1316]
	ldr	w9, [sp, #1312]
	ldr	w10, [sp, #1304]
	sub	w9, w9, w10
	ldr	w10, [sp, #1308]
	ldr	w11, [sp, #1304]
	lsl	w10, w10, w11
	str	w8, [sp, #1348]
	str	w9, [sp, #1344]
	str	w10, [sp, #1340]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1336]
	ldr	w8, [sp, #1336]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1332]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1328]
	ldr	w8, [sp, #1332]
	cbnz	w8, LBB1_539
; %bb.528:
	ldr	w8, [sp, #1336]
	cmp	w8, #1
	b.ne	LBB1_530
; %bb.529:
	str	wzr, [sp, #1328]
	b	LBB1_538
LBB1_530:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1328]
	ldr	w8, [sp, #1348]
	cbz	w8, LBB1_534
; %bb.531:
	ldr	w8, [sp, #1336]
	cmp	w8, #3
	b.ne	LBB1_533
; %bb.532:
	str	wzr, [sp, #1328]
LBB1_533:
	b	LBB1_537
LBB1_534:
	ldr	w8, [sp, #1336]
	cmp	w8, #2
	b.ne	LBB1_536
; %bb.535:
	str	wzr, [sp, #1328]
LBB1_536:
	b	LBB1_537
LBB1_537:
	b	LBB1_538
LBB1_538:
	b	LBB1_539
LBB1_539:
	ldr	w8, [sp, #1340]
	and	w8, w8, #0x7f
	str	w8, [sp, #1324]
	ldr	w8, [sp, #1344]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB1_559
; %bb.540:
	ldr	w8, [sp, #1344]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB1_543
; %bb.541:
	ldr	w8, [sp, #1344]
	cmp	w8, #253
	b.ne	LBB1_544
; %bb.542:
	ldr	w8, [sp, #1340]
	ldr	w9, [sp, #1328]
	add	w8, w8, w9
	tbz	w8, #31, LBB1_544
LBB1_543:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1408]
	ldr	w8, [sp, #1408]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1348]
	str	w8, [sp, #1404]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1400]
	str	wzr, [sp, #1396]
	ldr	w8, [sp, #1404]
	ldr	w9, [sp, #1400]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1396]
	add	w8, w8, w9
	ldr	w9, [sp, #1328]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1352]
	b	LBB1_564
LBB1_544:
	ldr	w8, [sp, #1344]
	tbz	w8, #31, LBB1_558
; %bb.545:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB1_548
; %bb.546:
	ldr	w9, [sp, #1344]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB1_548
; %bb.547:
	ldr	w8, [sp, #1340]
	ldr	w9, [sp, #1328]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB1_548:
	and	w8, w8, #0x1
	str	w8, [sp, #1320]
	ldr	w8, [sp, #1340]
	ldr	w9, [sp, #1344]
	neg	w9, w9
	str	w8, [sp, #1392]
	str	w9, [sp, #1388]
	add	x8, sp, #1340
	str	x8, [sp, #1376]
	ldr	w8, [sp, #1388]
	cbnz	w8, LBB1_550
; %bb.549:
	ldr	w8, [sp, #1392]
	str	w8, [sp, #1372]
	b	LBB1_554
LBB1_550:
	ldr	w8, [sp, #1388]
	cmp	w8, #32
	b.ge	LBB1_552
; %bb.551:
	ldr	w8, [sp, #1392]
	ldr	w9, [sp, #1388]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1392]
	ldr	w10, [sp, #1388]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1372]
	b	LBB1_553
LBB1_552:
	ldr	w8, [sp, #1392]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1372]
LBB1_553:
	b	LBB1_554
LBB1_554:                               ; %shift32RightJamming.exit36
	ldr	w8, [sp, #1372]
	ldr	x9, [sp, #1376]
	str	w8, [x9]
	str	wzr, [sp, #1344]
	ldr	w8, [sp, #1340]
	and	w8, w8, #0x7f
	str	w8, [sp, #1324]
	ldr	w8, [sp, #1320]
	cbz	w8, LBB1_557
; %bb.555:
	ldr	w8, [sp, #1324]
	cbz	w8, LBB1_557
; %bb.556:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1368]
	ldr	w8, [sp, #1368]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_557:
	b	LBB1_558
LBB1_558:
	b	LBB1_559
LBB1_559:
	ldr	w8, [sp, #1324]
	cbz	w8, LBB1_561
; %bb.560:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_561:
	ldr	w8, [sp, #1340]
	ldr	w9, [sp, #1328]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1340]
	ldr	w8, [sp, #1324]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1332]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1340]
	and	w8, w9, w8
	str	w8, [sp, #1340]
	ldr	w8, [sp, #1340]
	cbnz	w8, LBB1_563
; %bb.562:
	str	wzr, [sp, #1344]
LBB1_563:
	ldr	w8, [sp, #1348]
	ldr	w9, [sp, #1344]
	ldr	w10, [sp, #1340]
	str	w8, [sp, #1364]
	str	w9, [sp, #1360]
	str	w10, [sp, #1356]
	ldr	w8, [sp, #1364]
	ldr	w9, [sp, #1360]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1356]
	add	w8, w8, w9
	str	w8, [sp, #1352]
LBB1_564:                               ; %roundAndPackFloat32.exit35
	ldr	w8, [sp, #1352]
	str	w8, [sp, #1300]
LBB1_565:                               ; %subFloat32Sigs.exit34
	ldr	w8, [sp, #1300]
	str	w8, [sp, #1256]
LBB1_566:                               ; %float32_add.exit33
	ldr	w8, [sp, #1256]
	fmov	s0, w8
	ldr	x8, [sp, #16]
	ldr	s1, [x8, #8]
	ldr	x8, [sp, #8]
	ldr	s2, [x8, #8]
	fmov	w8, s1
	fmov	w9, s2
	str	w8, [sp, #848]
	str	w9, [sp, #844]
	ldr	w8, [sp, #848]
	str	w8, [sp, #1236]
	ldr	w8, [sp, #1236]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #816]
	ldr	w8, [sp, #848]
	str	w8, [sp, #1232]
	ldr	w8, [sp, #1232]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #828]
	ldr	w8, [sp, #848]
	str	w8, [sp, #1228]
	ldr	w8, [sp, #1228]
	lsr	w8, w8, #31
	str	w8, [sp, #840]
	ldr	w8, [sp, #844]
	str	w8, [sp, #1224]
	ldr	w8, [sp, #1224]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #812]
	ldr	w8, [sp, #844]
	str	w8, [sp, #1220]
	ldr	w8, [sp, #1220]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #824]
	ldr	w8, [sp, #844]
	str	w8, [sp, #1216]
	ldr	w8, [sp, #1216]
	lsr	w8, w8, #31
	str	w8, [sp, #836]
	ldr	w8, [sp, #840]
	ldr	w9, [sp, #836]
	eor	w8, w8, w9
	str	w8, [sp, #832]
	ldr	w8, [sp, #828]
	cmp	w8, #255
	b.ne	LBB1_600
; %bb.567:
	ldr	w8, [sp, #816]
	cbnz	w8, LBB1_570
; %bb.568:
	ldr	w8, [sp, #824]
	cmp	w8, #255
	b.ne	LBB1_597
; %bb.569:
	ldr	w8, [sp, #812]
	cbz	w8, LBB1_597
LBB1_570:
	ldr	w8, [sp, #848]
	ldr	w9, [sp, #844]
	str	w8, [sp, #1188]
	str	w9, [sp, #1184]
	ldr	w8, [sp, #1188]
	str	w8, [sp, #1212]
	ldr	w8, [sp, #1212]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1180]
	ldr	w8, [sp, #1188]
	str	w8, [sp, #1208]
	ldr	w8, [sp, #1208]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_572
; %bb.571:
	ldr	w8, [sp, #1208]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_572:                               ; %float32_is_signaling_nan.exit32
	and	w8, w8, #0x1
	str	w8, [sp, #1176]
	ldr	w8, [sp, #1184]
	str	w8, [sp, #1204]
	ldr	w8, [sp, #1204]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1172]
	ldr	w8, [sp, #1184]
	str	w8, [sp, #1200]
	ldr	w8, [sp, #1200]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_574
; %bb.573:
	ldr	w8, [sp, #1200]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_574:                               ; %float32_is_signaling_nan.exit31
	and	w8, w8, #0x1
	str	w8, [sp, #1168]
	ldr	w8, [sp, #1188]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1188]
	ldr	w8, [sp, #1184]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1184]
	ldr	w8, [sp, #1176]
	ldr	w9, [sp, #1168]
	orr	w8, w8, w9
	cbz	w8, LBB1_576
; %bb.575:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1196]
	ldr	w8, [sp, #1196]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_576:
	ldr	w8, [sp, #1176]
	cbz	w8, LBB1_583
; %bb.577:
	ldr	w8, [sp, #1168]
	cbz	w8, LBB1_579
; %bb.578:
	b	LBB1_587
LBB1_579:
	ldr	w8, [sp, #1172]
	cbz	w8, LBB1_581
; %bb.580:
	ldr	w8, [sp, #1184]
	b	LBB1_582
LBB1_581:
	ldr	w8, [sp, #1188]
LBB1_582:
	str	w8, [sp, #1192]
	b	LBB1_596
LBB1_583:
	ldr	w8, [sp, #1180]
	cbz	w8, LBB1_595
; %bb.584:
	ldr	w8, [sp, #1168]
	ldr	w9, [sp, #1172]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_586
; %bb.585:
	ldr	w8, [sp, #1188]
	str	w8, [sp, #1192]
	b	LBB1_596
LBB1_586:
	b	LBB1_587
LBB1_587:
	ldr	w8, [sp, #1188]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1184]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_589
; %bb.588:
	ldr	w8, [sp, #1184]
	str	w8, [sp, #1192]
	b	LBB1_596
LBB1_589:
	ldr	w8, [sp, #1184]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1188]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_591
; %bb.590:
	ldr	w8, [sp, #1188]
	str	w8, [sp, #1192]
	b	LBB1_596
LBB1_591:
	ldr	w8, [sp, #1188]
	ldr	w9, [sp, #1184]
	cmp	w8, w9
	b.hs	LBB1_593
; %bb.592:
	ldr	w8, [sp, #1188]
	b	LBB1_594
LBB1_593:
	ldr	w8, [sp, #1184]
LBB1_594:
	str	w8, [sp, #1192]
	b	LBB1_596
LBB1_595:
	ldr	w8, [sp, #1184]
	str	w8, [sp, #1192]
LBB1_596:                               ; %propagateFloat32NaN.exit30
	ldr	w8, [sp, #1192]
	str	w8, [sp, #852]
	b	LBB1_688
LBB1_597:
	ldr	w8, [sp, #824]
	ldr	w9, [sp, #812]
	orr	w8, w8, w9
	cbnz	w8, LBB1_599
; %bb.598:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1164]
	ldr	w8, [sp, #1164]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #852]
	b	LBB1_688
LBB1_599:
	ldr	w8, [sp, #832]
	str	w8, [sp, #1160]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1156]
	str	wzr, [sp, #1152]
	ldr	w8, [sp, #1160]
	ldr	w9, [sp, #1156]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1152]
	add	w8, w8, w9
	str	w8, [sp, #852]
	b	LBB1_688
LBB1_600:
	ldr	w8, [sp, #824]
	cmp	w8, #255
	b.ne	LBB1_632
; %bb.601:
	ldr	w8, [sp, #812]
	cbz	w8, LBB1_629
; %bb.602:
	ldr	w8, [sp, #848]
	ldr	w9, [sp, #844]
	str	w8, [sp, #1124]
	str	w9, [sp, #1120]
	ldr	w8, [sp, #1124]
	str	w8, [sp, #1148]
	ldr	w8, [sp, #1148]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1116]
	ldr	w8, [sp, #1124]
	str	w8, [sp, #1144]
	ldr	w8, [sp, #1144]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_604
; %bb.603:
	ldr	w8, [sp, #1144]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_604:                               ; %float32_is_signaling_nan.exit29
	and	w8, w8, #0x1
	str	w8, [sp, #1112]
	ldr	w8, [sp, #1120]
	str	w8, [sp, #1140]
	ldr	w8, [sp, #1140]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1108]
	ldr	w8, [sp, #1120]
	str	w8, [sp, #1136]
	ldr	w8, [sp, #1136]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_606
; %bb.605:
	ldr	w8, [sp, #1136]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_606:                               ; %float32_is_signaling_nan.exit28
	and	w8, w8, #0x1
	str	w8, [sp, #1104]
	ldr	w8, [sp, #1124]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1124]
	ldr	w8, [sp, #1120]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1120]
	ldr	w8, [sp, #1112]
	ldr	w9, [sp, #1104]
	orr	w8, w8, w9
	cbz	w8, LBB1_608
; %bb.607:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1132]
	ldr	w8, [sp, #1132]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_608:
	ldr	w8, [sp, #1112]
	cbz	w8, LBB1_615
; %bb.609:
	ldr	w8, [sp, #1104]
	cbz	w8, LBB1_611
; %bb.610:
	b	LBB1_619
LBB1_611:
	ldr	w8, [sp, #1108]
	cbz	w8, LBB1_613
; %bb.612:
	ldr	w8, [sp, #1120]
	b	LBB1_614
LBB1_613:
	ldr	w8, [sp, #1124]
LBB1_614:
	str	w8, [sp, #1128]
	b	LBB1_628
LBB1_615:
	ldr	w8, [sp, #1116]
	cbz	w8, LBB1_627
; %bb.616:
	ldr	w8, [sp, #1104]
	ldr	w9, [sp, #1108]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_618
; %bb.617:
	ldr	w8, [sp, #1124]
	str	w8, [sp, #1128]
	b	LBB1_628
LBB1_618:
	b	LBB1_619
LBB1_619:
	ldr	w8, [sp, #1124]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1120]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_621
; %bb.620:
	ldr	w8, [sp, #1120]
	str	w8, [sp, #1128]
	b	LBB1_628
LBB1_621:
	ldr	w8, [sp, #1120]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1124]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_623
; %bb.622:
	ldr	w8, [sp, #1124]
	str	w8, [sp, #1128]
	b	LBB1_628
LBB1_623:
	ldr	w8, [sp, #1124]
	ldr	w9, [sp, #1120]
	cmp	w8, w9
	b.hs	LBB1_625
; %bb.624:
	ldr	w8, [sp, #1124]
	b	LBB1_626
LBB1_625:
	ldr	w8, [sp, #1120]
LBB1_626:
	str	w8, [sp, #1128]
	b	LBB1_628
LBB1_627:
	ldr	w8, [sp, #1120]
	str	w8, [sp, #1128]
LBB1_628:                               ; %propagateFloat32NaN.exit27
	ldr	w8, [sp, #1128]
	str	w8, [sp, #852]
	b	LBB1_688
LBB1_629:
	ldr	w8, [sp, #828]
	ldr	w9, [sp, #816]
	orr	w8, w8, w9
	cbnz	w8, LBB1_631
; %bb.630:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1100]
	ldr	w8, [sp, #1100]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #852]
	b	LBB1_688
LBB1_631:
	ldr	w8, [sp, #832]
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
	str	w8, [sp, #852]
	b	LBB1_688
LBB1_632:
	ldr	w8, [sp, #828]
	cbnz	w8, LBB1_640
; %bb.633:
	ldr	w8, [sp, #816]
	cbnz	w8, LBB1_635
; %bb.634:
	ldr	w8, [sp, #832]
	str	w8, [sp, #1084]
	str	wzr, [sp, #1080]
	str	wzr, [sp, #1076]
	ldr	w8, [sp, #1084]
	ldr	w9, [sp, #1080]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1076]
	add	w8, w8, w9
	str	w8, [sp, #852]
	b	LBB1_688
LBB1_635:
	ldr	w8, [sp, #816]
	str	w8, [sp, #1064]
	add	x8, sp, #828
	str	x8, [sp, #1056]
	add	x8, sp, #816
	str	x8, [sp, #1048]
	ldr	w8, [sp, #1064]
	str	w8, [sp, #1072]
	str	wzr, [sp, #1068]
	ldr	w8, [sp, #1072]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_637
; %bb.636:
	ldr	w8, [sp, #1068]
	add	w8, w8, #16
	str	w8, [sp, #1068]
	ldr	w8, [sp, #1072]
	lsl	w8, w8, #16
	str	w8, [sp, #1072]
LBB1_637:
	ldr	w8, [sp, #1072]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_639
; %bb.638:
	ldr	w8, [sp, #1068]
	add	w8, w8, #8
	str	w8, [sp, #1068]
	ldr	w8, [sp, #1072]
	lsl	w8, w8, #8
	str	w8, [sp, #1072]
LBB1_639:                               ; %countLeadingZeros32.exit26
	ldr	w8, [sp, #1072]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1068]
	add	w8, w9, w8
	str	w8, [sp, #1068]
	ldr	w8, [sp, #1068]
	sub	w8, w8, #8
	str	w8, [sp, #1044]
	ldr	w8, [sp, #1064]
	ldr	w9, [sp, #1044]
	lsl	w8, w8, w9
	ldr	x9, [sp, #1048]
	str	w8, [x9]
	ldr	w8, [sp, #1044]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #1056]
	str	w8, [x9]
LBB1_640:
	ldr	w8, [sp, #824]
	cbnz	w8, LBB1_648
; %bb.641:
	ldr	w8, [sp, #812]
	cbnz	w8, LBB1_643
; %bb.642:
	ldr	w8, [sp, #832]
	str	w8, [sp, #1040]
	str	wzr, [sp, #1036]
	str	wzr, [sp, #1032]
	ldr	w8, [sp, #1040]
	ldr	w9, [sp, #1036]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1032]
	add	w8, w8, w9
	str	w8, [sp, #852]
	b	LBB1_688
LBB1_643:
	ldr	w8, [sp, #812]
	str	w8, [sp, #1020]
	add	x8, sp, #824
	str	x8, [sp, #1008]
	add	x8, sp, #812
	str	x8, [sp, #1000]
	ldr	w8, [sp, #1020]
	str	w8, [sp, #1028]
	str	wzr, [sp, #1024]
	ldr	w8, [sp, #1028]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_645
; %bb.644:
	ldr	w8, [sp, #1024]
	add	w8, w8, #16
	str	w8, [sp, #1024]
	ldr	w8, [sp, #1028]
	lsl	w8, w8, #16
	str	w8, [sp, #1028]
LBB1_645:
	ldr	w8, [sp, #1028]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_647
; %bb.646:
	ldr	w8, [sp, #1024]
	add	w8, w8, #8
	str	w8, [sp, #1024]
	ldr	w8, [sp, #1028]
	lsl	w8, w8, #8
	str	w8, [sp, #1028]
LBB1_647:                               ; %countLeadingZeros32.exit25
	ldr	w8, [sp, #1028]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1024]
	add	w8, w9, w8
	str	w8, [sp, #1024]
	ldr	w8, [sp, #1024]
	sub	w8, w8, #8
	str	w8, [sp, #996]
	ldr	w8, [sp, #1020]
	ldr	w9, [sp, #996]
	lsl	w8, w8, w9
	ldr	x9, [sp, #1000]
	str	w8, [x9]
	ldr	w8, [sp, #996]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #1008]
	str	w8, [x9]
LBB1_648:
	ldr	w8, [sp, #828]
	ldr	w9, [sp, #824]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #820]
	ldr	w8, [sp, #816]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #816]
	ldr	w8, [sp, #812]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #812]
	ldr	w8, [sp, #816]
	ldr	w9, [sp, #812]
	str	w8, [sp, #992]
	str	w9, [sp, #988]
	add	x8, sp, #808
	str	x8, [sp, #976]
	add	x8, sp, #804
	str	x8, [sp, #968]
	ldr	w8, [sp, #992]
	strh	w8, [sp, #964]
	ldr	w8, [sp, #992]
	lsr	w8, w8, #16
	strh	w8, [sp, #966]
	ldr	w8, [sp, #988]
	strh	w8, [sp, #960]
	ldr	w8, [sp, #988]
	lsr	w8, w8, #16
	strh	w8, [sp, #962]
	ldrh	w8, [sp, #964]
	ldrh	w9, [sp, #960]
	mul	w8, w8, w9
	str	w8, [sp, #944]
	ldrh	w8, [sp, #964]
	ldrh	w9, [sp, #962]
	mul	w8, w8, w9
	str	w8, [sp, #952]
	ldrh	w8, [sp, #966]
	ldrh	w9, [sp, #960]
	mul	w8, w8, w9
	str	w8, [sp, #948]
	ldrh	w8, [sp, #966]
	ldrh	w9, [sp, #962]
	mul	w8, w8, w9
	str	w8, [sp, #956]
	ldr	w8, [sp, #948]
	ldr	w9, [sp, #952]
	add	w8, w9, w8
	str	w8, [sp, #952]
	ldr	w8, [sp, #952]
	ldr	w9, [sp, #948]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #952]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #956]
	add	w8, w9, w8
	str	w8, [sp, #956]
	ldr	w8, [sp, #952]
	lsl	w8, w8, #16
	str	w8, [sp, #952]
	ldr	w8, [sp, #952]
	ldr	w9, [sp, #944]
	add	w8, w9, w8
	str	w8, [sp, #944]
	ldr	w8, [sp, #944]
	ldr	w9, [sp, #952]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #956]
	add	w8, w9, w8
	str	w8, [sp, #956]
	ldr	w8, [sp, #944]
	ldr	x9, [sp, #968]
	str	w8, [x9]
	ldr	w8, [sp, #956]
	ldr	x9, [sp, #976]
	str	w8, [x9]
	ldr	w8, [sp, #804]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #808]
	orr	w8, w9, w8
	str	w8, [sp, #808]
	ldr	w8, [sp, #808]
	cmp	wzr, w8, lsl #1
	b.gt	LBB1_650
; %bb.649:
	ldr	w8, [sp, #808]
	lsl	w8, w8, #1
	str	w8, [sp, #808]
	ldr	w8, [sp, #820]
	sub	w8, w8, #1
	str	w8, [sp, #820]
LBB1_650:
	ldr	w8, [sp, #832]
	ldr	w9, [sp, #820]
	ldr	w10, [sp, #808]
	str	w8, [sp, #884]
	str	w9, [sp, #880]
	str	w10, [sp, #876]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #872]
	ldr	w8, [sp, #872]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #868]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #864]
	ldr	w8, [sp, #868]
	cbnz	w8, LBB1_662
; %bb.651:
	ldr	w8, [sp, #872]
	cmp	w8, #1
	b.ne	LBB1_653
; %bb.652:
	str	wzr, [sp, #864]
	b	LBB1_661
LBB1_653:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #864]
	ldr	w8, [sp, #884]
	cbz	w8, LBB1_657
; %bb.654:
	ldr	w8, [sp, #872]
	cmp	w8, #3
	b.ne	LBB1_656
; %bb.655:
	str	wzr, [sp, #864]
LBB1_656:
	b	LBB1_660
LBB1_657:
	ldr	w8, [sp, #872]
	cmp	w8, #2
	b.ne	LBB1_659
; %bb.658:
	str	wzr, [sp, #864]
LBB1_659:
	b	LBB1_660
LBB1_660:
	b	LBB1_661
LBB1_661:
	b	LBB1_662
LBB1_662:
	ldr	w8, [sp, #876]
	and	w8, w8, #0x7f
	str	w8, [sp, #860]
	ldr	w8, [sp, #880]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB1_682
; %bb.663:
	ldr	w8, [sp, #880]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB1_666
; %bb.664:
	ldr	w8, [sp, #880]
	cmp	w8, #253
	b.ne	LBB1_667
; %bb.665:
	ldr	w8, [sp, #876]
	ldr	w9, [sp, #864]
	add	w8, w8, w9
	tbz	w8, #31, LBB1_667
LBB1_666:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #940]
	ldr	w8, [sp, #940]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #884]
	str	w8, [sp, #936]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #932]
	str	wzr, [sp, #928]
	ldr	w8, [sp, #936]
	ldr	w9, [sp, #932]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #928]
	add	w8, w8, w9
	ldr	w9, [sp, #864]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #888]
	b	LBB1_687
LBB1_667:
	ldr	w8, [sp, #880]
	tbz	w8, #31, LBB1_681
; %bb.668:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB1_671
; %bb.669:
	ldr	w9, [sp, #880]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB1_671
; %bb.670:
	ldr	w8, [sp, #876]
	ldr	w9, [sp, #864]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB1_671:
	and	w8, w8, #0x1
	str	w8, [sp, #856]
	ldr	w8, [sp, #876]
	ldr	w9, [sp, #880]
	neg	w9, w9
	str	w8, [sp, #924]
	str	w9, [sp, #920]
	add	x8, sp, #876
	str	x8, [sp, #912]
	ldr	w8, [sp, #920]
	cbnz	w8, LBB1_673
; %bb.672:
	ldr	w8, [sp, #924]
	str	w8, [sp, #908]
	b	LBB1_677
LBB1_673:
	ldr	w8, [sp, #920]
	cmp	w8, #32
	b.ge	LBB1_675
; %bb.674:
	ldr	w8, [sp, #924]
	ldr	w9, [sp, #920]
	lsr	w8, w8, w9
	ldr	w9, [sp, #924]
	ldr	w10, [sp, #920]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #908]
	b	LBB1_676
LBB1_675:
	ldr	w8, [sp, #924]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #908]
LBB1_676:
	b	LBB1_677
LBB1_677:                               ; %shift32RightJamming.exit24
	ldr	w8, [sp, #908]
	ldr	x9, [sp, #912]
	str	w8, [x9]
	str	wzr, [sp, #880]
	ldr	w8, [sp, #876]
	and	w8, w8, #0x7f
	str	w8, [sp, #860]
	ldr	w8, [sp, #856]
	cbz	w8, LBB1_680
; %bb.678:
	ldr	w8, [sp, #860]
	cbz	w8, LBB1_680
; %bb.679:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #904]
	ldr	w8, [sp, #904]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_680:
	b	LBB1_681
LBB1_681:
	b	LBB1_682
LBB1_682:
	ldr	w8, [sp, #860]
	cbz	w8, LBB1_684
; %bb.683:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_684:
	ldr	w8, [sp, #876]
	ldr	w9, [sp, #864]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #876]
	ldr	w8, [sp, #860]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #868]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #876]
	and	w8, w9, w8
	str	w8, [sp, #876]
	ldr	w8, [sp, #876]
	cbnz	w8, LBB1_686
; %bb.685:
	str	wzr, [sp, #880]
LBB1_686:
	ldr	w8, [sp, #884]
	ldr	w9, [sp, #880]
	ldr	w10, [sp, #876]
	str	w8, [sp, #900]
	str	w9, [sp, #896]
	str	w10, [sp, #892]
	ldr	w8, [sp, #900]
	ldr	w9, [sp, #896]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #892]
	add	w8, w8, w9
	str	w8, [sp, #888]
LBB1_687:                               ; %roundAndPackFloat32.exit23
	ldr	w8, [sp, #888]
	str	w8, [sp, #852]
LBB1_688:                               ; %float32_mul.exit
	ldr	w8, [sp, #852]
	fmov	s1, w8
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #36]
	str	w9, [sp, #32]
	ldr	w8, [sp, #36]
	str	w8, [sp, #800]
	ldr	w8, [sp, #800]
	lsr	w8, w8, #31
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	str	w8, [sp, #796]
	ldr	w8, [sp, #796]
	lsr	w8, w8, #31
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	cmp	w8, w9
	b.ne	LBB1_846
; %bb.689:
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #28]
	str	w8, [sp, #472]
	str	w9, [sp, #468]
	str	w10, [sp, #464]
	ldr	w8, [sp, #472]
	str	w8, [sp, #792]
	ldr	w8, [sp, #792]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #448]
	ldr	w8, [sp, #472]
	str	w8, [sp, #788]
	ldr	w8, [sp, #788]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #460]
	ldr	w8, [sp, #468]
	str	w8, [sp, #784]
	ldr	w8, [sp, #784]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #444]
	ldr	w8, [sp, #468]
	str	w8, [sp, #780]
	ldr	w8, [sp, #780]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #456]
	ldr	w8, [sp, #460]
	ldr	w9, [sp, #456]
	sub	w8, w8, w9
	str	w8, [sp, #436]
	ldr	w8, [sp, #448]
	lsl	w8, w8, #6
	str	w8, [sp, #448]
	ldr	w8, [sp, #444]
	lsl	w8, w8, #6
	str	w8, [sp, #444]
	ldr	w8, [sp, #436]
	cmp	wzr, w8
	b.ge	LBB1_730
; %bb.690:
	ldr	w8, [sp, #460]
	cmp	w8, #255
	b.ne	LBB1_720
; %bb.691:
	ldr	w8, [sp, #448]
	cbz	w8, LBB1_719
; %bb.692:
	ldr	w8, [sp, #472]
	ldr	w9, [sp, #468]
	str	w8, [sp, #752]
	str	w9, [sp, #748]
	ldr	w8, [sp, #752]
	str	w8, [sp, #776]
	ldr	w8, [sp, #776]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #744]
	ldr	w8, [sp, #752]
	str	w8, [sp, #772]
	ldr	w8, [sp, #772]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_694
; %bb.693:
	ldr	w8, [sp, #772]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_694:                               ; %float32_is_signaling_nan.exit22
	and	w8, w8, #0x1
	str	w8, [sp, #740]
	ldr	w8, [sp, #748]
	str	w8, [sp, #768]
	ldr	w8, [sp, #768]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #736]
	ldr	w8, [sp, #748]
	str	w8, [sp, #764]
	ldr	w8, [sp, #764]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_696
; %bb.695:
	ldr	w8, [sp, #764]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_696:                               ; %float32_is_signaling_nan.exit21
	and	w8, w8, #0x1
	str	w8, [sp, #732]
	ldr	w8, [sp, #752]
	orr	w8, w8, #0x400000
	str	w8, [sp, #752]
	ldr	w8, [sp, #748]
	orr	w8, w8, #0x400000
	str	w8, [sp, #748]
	ldr	w8, [sp, #740]
	ldr	w9, [sp, #732]
	orr	w8, w8, w9
	cbz	w8, LBB1_698
; %bb.697:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #760]
	ldr	w8, [sp, #760]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_698:
	ldr	w8, [sp, #740]
	cbz	w8, LBB1_705
; %bb.699:
	ldr	w8, [sp, #732]
	cbz	w8, LBB1_701
; %bb.700:
	b	LBB1_709
LBB1_701:
	ldr	w8, [sp, #736]
	cbz	w8, LBB1_703
; %bb.702:
	ldr	w8, [sp, #748]
	b	LBB1_704
LBB1_703:
	ldr	w8, [sp, #752]
LBB1_704:
	str	w8, [sp, #756]
	b	LBB1_718
LBB1_705:
	ldr	w8, [sp, #744]
	cbz	w8, LBB1_717
; %bb.706:
	ldr	w8, [sp, #732]
	ldr	w9, [sp, #736]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_708
; %bb.707:
	ldr	w8, [sp, #752]
	str	w8, [sp, #756]
	b	LBB1_718
LBB1_708:
	b	LBB1_709
LBB1_709:
	ldr	w8, [sp, #752]
	lsl	w8, w8, #1
	ldr	w9, [sp, #748]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_711
; %bb.710:
	ldr	w8, [sp, #748]
	str	w8, [sp, #756]
	b	LBB1_718
LBB1_711:
	ldr	w8, [sp, #748]
	lsl	w8, w8, #1
	ldr	w9, [sp, #752]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_713
; %bb.712:
	ldr	w8, [sp, #752]
	str	w8, [sp, #756]
	b	LBB1_718
LBB1_713:
	ldr	w8, [sp, #752]
	ldr	w9, [sp, #748]
	cmp	w8, w9
	b.hs	LBB1_715
; %bb.714:
	ldr	w8, [sp, #752]
	b	LBB1_716
LBB1_715:
	ldr	w8, [sp, #748]
LBB1_716:
	str	w8, [sp, #756]
	b	LBB1_718
LBB1_717:
	ldr	w8, [sp, #748]
	str	w8, [sp, #756]
LBB1_718:                               ; %propagateFloat32NaN.exit20
	ldr	w8, [sp, #756]
	str	w8, [sp, #476]
	b	LBB1_845
LBB1_719:
	ldr	w8, [sp, #472]
	str	w8, [sp, #476]
	b	LBB1_845
LBB1_720:
	ldr	w8, [sp, #456]
	cbnz	w8, LBB1_722
; %bb.721:
	ldr	w8, [sp, #436]
	sub	w8, w8, #1
	str	w8, [sp, #436]
	b	LBB1_723
LBB1_722:
	ldr	w8, [sp, #444]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #444]
LBB1_723:
	ldr	w8, [sp, #444]
	ldr	w9, [sp, #436]
	str	w8, [sp, #728]
	str	w9, [sp, #724]
	add	x8, sp, #444
	str	x8, [sp, #712]
	ldr	w8, [sp, #724]
	cbnz	w8, LBB1_725
; %bb.724:
	ldr	w8, [sp, #728]
	str	w8, [sp, #708]
	b	LBB1_729
LBB1_725:
	ldr	w8, [sp, #724]
	cmp	w8, #32
	b.ge	LBB1_727
; %bb.726:
	ldr	w8, [sp, #728]
	ldr	w9, [sp, #724]
	lsr	w8, w8, w9
	ldr	w9, [sp, #728]
	ldr	w10, [sp, #724]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #708]
	b	LBB1_728
LBB1_727:
	ldr	w8, [sp, #728]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #708]
LBB1_728:
	b	LBB1_729
LBB1_729:                               ; %shift32RightJamming.exit19
	ldr	w8, [sp, #708]
	ldr	x9, [sp, #712]
	str	w8, [x9]
	ldr	w8, [sp, #460]
	str	w8, [sp, #452]
	b	LBB1_804
LBB1_730:
	ldr	w8, [sp, #436]
	tbz	w8, #31, LBB1_771
; %bb.731:
	ldr	w8, [sp, #456]
	cmp	w8, #255
	b.ne	LBB1_761
; %bb.732:
	ldr	w8, [sp, #444]
	cbz	w8, LBB1_760
; %bb.733:
	ldr	w8, [sp, #472]
	ldr	w9, [sp, #468]
	str	w8, [sp, #680]
	str	w9, [sp, #676]
	ldr	w8, [sp, #680]
	str	w8, [sp, #704]
	ldr	w8, [sp, #704]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #672]
	ldr	w8, [sp, #680]
	str	w8, [sp, #700]
	ldr	w8, [sp, #700]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_735
; %bb.734:
	ldr	w8, [sp, #700]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_735:                               ; %float32_is_signaling_nan.exit18
	and	w8, w8, #0x1
	str	w8, [sp, #668]
	ldr	w8, [sp, #676]
	str	w8, [sp, #696]
	ldr	w8, [sp, #696]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #664]
	ldr	w8, [sp, #676]
	str	w8, [sp, #692]
	ldr	w8, [sp, #692]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_737
; %bb.736:
	ldr	w8, [sp, #692]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_737:                               ; %float32_is_signaling_nan.exit17
	and	w8, w8, #0x1
	str	w8, [sp, #660]
	ldr	w8, [sp, #680]
	orr	w8, w8, #0x400000
	str	w8, [sp, #680]
	ldr	w8, [sp, #676]
	orr	w8, w8, #0x400000
	str	w8, [sp, #676]
	ldr	w8, [sp, #668]
	ldr	w9, [sp, #660]
	orr	w8, w8, w9
	cbz	w8, LBB1_739
; %bb.738:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #688]
	ldr	w8, [sp, #688]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_739:
	ldr	w8, [sp, #668]
	cbz	w8, LBB1_746
; %bb.740:
	ldr	w8, [sp, #660]
	cbz	w8, LBB1_742
; %bb.741:
	b	LBB1_750
LBB1_742:
	ldr	w8, [sp, #664]
	cbz	w8, LBB1_744
; %bb.743:
	ldr	w8, [sp, #676]
	b	LBB1_745
LBB1_744:
	ldr	w8, [sp, #680]
LBB1_745:
	str	w8, [sp, #684]
	b	LBB1_759
LBB1_746:
	ldr	w8, [sp, #672]
	cbz	w8, LBB1_758
; %bb.747:
	ldr	w8, [sp, #660]
	ldr	w9, [sp, #664]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_749
; %bb.748:
	ldr	w8, [sp, #680]
	str	w8, [sp, #684]
	b	LBB1_759
LBB1_749:
	b	LBB1_750
LBB1_750:
	ldr	w8, [sp, #680]
	lsl	w8, w8, #1
	ldr	w9, [sp, #676]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_752
; %bb.751:
	ldr	w8, [sp, #676]
	str	w8, [sp, #684]
	b	LBB1_759
LBB1_752:
	ldr	w8, [sp, #676]
	lsl	w8, w8, #1
	ldr	w9, [sp, #680]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_754
; %bb.753:
	ldr	w8, [sp, #680]
	str	w8, [sp, #684]
	b	LBB1_759
LBB1_754:
	ldr	w8, [sp, #680]
	ldr	w9, [sp, #676]
	cmp	w8, w9
	b.hs	LBB1_756
; %bb.755:
	ldr	w8, [sp, #680]
	b	LBB1_757
LBB1_756:
	ldr	w8, [sp, #676]
LBB1_757:
	str	w8, [sp, #684]
	b	LBB1_759
LBB1_758:
	ldr	w8, [sp, #676]
	str	w8, [sp, #684]
LBB1_759:                               ; %propagateFloat32NaN.exit16
	ldr	w8, [sp, #684]
	str	w8, [sp, #476]
	b	LBB1_845
LBB1_760:
	ldr	w8, [sp, #464]
	str	w8, [sp, #656]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #652]
	str	wzr, [sp, #648]
	ldr	w8, [sp, #656]
	ldr	w9, [sp, #652]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #648]
	add	w8, w8, w9
	str	w8, [sp, #476]
	b	LBB1_845
LBB1_761:
	ldr	w8, [sp, #460]
	cbnz	w8, LBB1_763
; %bb.762:
	ldr	w8, [sp, #436]
	add	w8, w8, #1
	str	w8, [sp, #436]
	b	LBB1_764
LBB1_763:
	ldr	w8, [sp, #448]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #448]
LBB1_764:
	ldr	w8, [sp, #448]
	ldr	w9, [sp, #436]
	neg	w9, w9
	str	w8, [sp, #644]
	str	w9, [sp, #640]
	add	x8, sp, #448
	str	x8, [sp, #632]
	ldr	w8, [sp, #640]
	cbnz	w8, LBB1_766
; %bb.765:
	ldr	w8, [sp, #644]
	str	w8, [sp, #628]
	b	LBB1_770
LBB1_766:
	ldr	w8, [sp, #640]
	cmp	w8, #32
	b.ge	LBB1_768
; %bb.767:
	ldr	w8, [sp, #644]
	ldr	w9, [sp, #640]
	lsr	w8, w8, w9
	ldr	w9, [sp, #644]
	ldr	w10, [sp, #640]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #628]
	b	LBB1_769
LBB1_768:
	ldr	w8, [sp, #644]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #628]
LBB1_769:
	b	LBB1_770
LBB1_770:                               ; %shift32RightJamming.exit15
	ldr	w8, [sp, #628]
	ldr	x9, [sp, #632]
	str	w8, [x9]
	ldr	w8, [sp, #456]
	str	w8, [sp, #452]
	b	LBB1_804
LBB1_771:
	ldr	w8, [sp, #460]
	cmp	w8, #255
	b.ne	LBB1_801
; %bb.772:
	ldr	w8, [sp, #448]
	ldr	w9, [sp, #444]
	orr	w8, w8, w9
	cbz	w8, LBB1_800
; %bb.773:
	ldr	w8, [sp, #472]
	ldr	w9, [sp, #468]
	str	w8, [sp, #600]
	str	w9, [sp, #596]
	ldr	w8, [sp, #600]
	str	w8, [sp, #624]
	ldr	w8, [sp, #624]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #592]
	ldr	w8, [sp, #600]
	str	w8, [sp, #620]
	ldr	w8, [sp, #620]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_775
; %bb.774:
	ldr	w8, [sp, #620]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_775:                               ; %float32_is_signaling_nan.exit14
	and	w8, w8, #0x1
	str	w8, [sp, #588]
	ldr	w8, [sp, #596]
	str	w8, [sp, #616]
	ldr	w8, [sp, #616]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #584]
	ldr	w8, [sp, #596]
	str	w8, [sp, #612]
	ldr	w8, [sp, #612]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_777
; %bb.776:
	ldr	w8, [sp, #612]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_777:                               ; %float32_is_signaling_nan.exit13
	and	w8, w8, #0x1
	str	w8, [sp, #580]
	ldr	w8, [sp, #600]
	orr	w8, w8, #0x400000
	str	w8, [sp, #600]
	ldr	w8, [sp, #596]
	orr	w8, w8, #0x400000
	str	w8, [sp, #596]
	ldr	w8, [sp, #588]
	ldr	w9, [sp, #580]
	orr	w8, w8, w9
	cbz	w8, LBB1_779
; %bb.778:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #608]
	ldr	w8, [sp, #608]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_779:
	ldr	w8, [sp, #588]
	cbz	w8, LBB1_786
; %bb.780:
	ldr	w8, [sp, #580]
	cbz	w8, LBB1_782
; %bb.781:
	b	LBB1_790
LBB1_782:
	ldr	w8, [sp, #584]
	cbz	w8, LBB1_784
; %bb.783:
	ldr	w8, [sp, #596]
	b	LBB1_785
LBB1_784:
	ldr	w8, [sp, #600]
LBB1_785:
	str	w8, [sp, #604]
	b	LBB1_799
LBB1_786:
	ldr	w8, [sp, #592]
	cbz	w8, LBB1_798
; %bb.787:
	ldr	w8, [sp, #580]
	ldr	w9, [sp, #584]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_789
; %bb.788:
	ldr	w8, [sp, #600]
	str	w8, [sp, #604]
	b	LBB1_799
LBB1_789:
	b	LBB1_790
LBB1_790:
	ldr	w8, [sp, #600]
	lsl	w8, w8, #1
	ldr	w9, [sp, #596]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_792
; %bb.791:
	ldr	w8, [sp, #596]
	str	w8, [sp, #604]
	b	LBB1_799
LBB1_792:
	ldr	w8, [sp, #596]
	lsl	w8, w8, #1
	ldr	w9, [sp, #600]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_794
; %bb.793:
	ldr	w8, [sp, #600]
	str	w8, [sp, #604]
	b	LBB1_799
LBB1_794:
	ldr	w8, [sp, #600]
	ldr	w9, [sp, #596]
	cmp	w8, w9
	b.hs	LBB1_796
; %bb.795:
	ldr	w8, [sp, #600]
	b	LBB1_797
LBB1_796:
	ldr	w8, [sp, #596]
LBB1_797:
	str	w8, [sp, #604]
	b	LBB1_799
LBB1_798:
	ldr	w8, [sp, #596]
	str	w8, [sp, #604]
LBB1_799:                               ; %propagateFloat32NaN.exit12
	ldr	w8, [sp, #604]
	str	w8, [sp, #476]
	b	LBB1_845
LBB1_800:
	ldr	w8, [sp, #472]
	str	w8, [sp, #476]
	b	LBB1_845
LBB1_801:
	ldr	w8, [sp, #460]
	cbnz	w8, LBB1_803
; %bb.802:
	ldr	w8, [sp, #464]
	ldr	w9, [sp, #448]
	ldr	w10, [sp, #444]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #576]
	str	wzr, [sp, #572]
	str	w9, [sp, #568]
	ldr	w8, [sp, #576]
	ldr	w9, [sp, #572]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #568]
	add	w8, w8, w9
	str	w8, [sp, #476]
	b	LBB1_845
LBB1_803:
	ldr	w8, [sp, #448]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #444]
	add	w8, w8, w9
	str	w8, [sp, #440]
	ldr	w8, [sp, #460]
	str	w8, [sp, #452]
	b	LBB1_807
LBB1_804:
	ldr	w8, [sp, #448]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #448]
	ldr	w8, [sp, #448]
	ldr	w9, [sp, #444]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #440]
	ldr	w8, [sp, #452]
	sub	w8, w8, #1
	str	w8, [sp, #452]
	ldr	w8, [sp, #440]
	tbz	w8, #31, LBB1_806
; %bb.805:
	ldr	w8, [sp, #448]
	ldr	w9, [sp, #444]
	add	w8, w8, w9
	str	w8, [sp, #440]
	ldr	w8, [sp, #452]
	add	w8, w8, #1
	str	w8, [sp, #452]
LBB1_806:
	b	LBB1_807
LBB1_807:
	ldr	w8, [sp, #464]
	ldr	w9, [sp, #452]
	ldr	w10, [sp, #440]
	str	w8, [sp, #508]
	str	w9, [sp, #504]
	str	w10, [sp, #500]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #496]
	ldr	w8, [sp, #496]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #492]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #488]
	ldr	w8, [sp, #492]
	cbnz	w8, LBB1_819
; %bb.808:
	ldr	w8, [sp, #496]
	cmp	w8, #1
	b.ne	LBB1_810
; %bb.809:
	str	wzr, [sp, #488]
	b	LBB1_818
LBB1_810:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #488]
	ldr	w8, [sp, #508]
	cbz	w8, LBB1_814
; %bb.811:
	ldr	w8, [sp, #496]
	cmp	w8, #3
	b.ne	LBB1_813
; %bb.812:
	str	wzr, [sp, #488]
LBB1_813:
	b	LBB1_817
LBB1_814:
	ldr	w8, [sp, #496]
	cmp	w8, #2
	b.ne	LBB1_816
; %bb.815:
	str	wzr, [sp, #488]
LBB1_816:
	b	LBB1_817
LBB1_817:
	b	LBB1_818
LBB1_818:
	b	LBB1_819
LBB1_819:
	ldr	w8, [sp, #500]
	and	w8, w8, #0x7f
	str	w8, [sp, #484]
	ldr	w8, [sp, #504]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB1_839
; %bb.820:
	ldr	w8, [sp, #504]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB1_823
; %bb.821:
	ldr	w8, [sp, #504]
	cmp	w8, #253
	b.ne	LBB1_824
; %bb.822:
	ldr	w8, [sp, #500]
	ldr	w9, [sp, #488]
	add	w8, w8, w9
	tbz	w8, #31, LBB1_824
LBB1_823:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #564]
	ldr	w8, [sp, #564]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #508]
	str	w8, [sp, #560]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #556]
	str	wzr, [sp, #552]
	ldr	w8, [sp, #560]
	ldr	w9, [sp, #556]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #552]
	add	w8, w8, w9
	ldr	w9, [sp, #488]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #512]
	b	LBB1_844
LBB1_824:
	ldr	w8, [sp, #504]
	tbz	w8, #31, LBB1_838
; %bb.825:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB1_828
; %bb.826:
	ldr	w9, [sp, #504]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB1_828
; %bb.827:
	ldr	w8, [sp, #500]
	ldr	w9, [sp, #488]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB1_828:
	and	w8, w8, #0x1
	str	w8, [sp, #480]
	ldr	w8, [sp, #500]
	ldr	w9, [sp, #504]
	neg	w9, w9
	str	w8, [sp, #548]
	str	w9, [sp, #544]
	add	x8, sp, #500
	str	x8, [sp, #536]
	ldr	w8, [sp, #544]
	cbnz	w8, LBB1_830
; %bb.829:
	ldr	w8, [sp, #548]
	str	w8, [sp, #532]
	b	LBB1_834
LBB1_830:
	ldr	w8, [sp, #544]
	cmp	w8, #32
	b.ge	LBB1_832
; %bb.831:
	ldr	w8, [sp, #548]
	ldr	w9, [sp, #544]
	lsr	w8, w8, w9
	ldr	w9, [sp, #548]
	ldr	w10, [sp, #544]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #532]
	b	LBB1_833
LBB1_832:
	ldr	w8, [sp, #548]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #532]
LBB1_833:
	b	LBB1_834
LBB1_834:                               ; %shift32RightJamming.exit11
	ldr	w8, [sp, #532]
	ldr	x9, [sp, #536]
	str	w8, [x9]
	str	wzr, [sp, #504]
	ldr	w8, [sp, #500]
	and	w8, w8, #0x7f
	str	w8, [sp, #484]
	ldr	w8, [sp, #480]
	cbz	w8, LBB1_837
; %bb.835:
	ldr	w8, [sp, #484]
	cbz	w8, LBB1_837
; %bb.836:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #528]
	ldr	w8, [sp, #528]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_837:
	b	LBB1_838
LBB1_838:
	b	LBB1_839
LBB1_839:
	ldr	w8, [sp, #484]
	cbz	w8, LBB1_841
; %bb.840:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_841:
	ldr	w8, [sp, #500]
	ldr	w9, [sp, #488]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #500]
	ldr	w8, [sp, #484]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #492]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #500]
	and	w8, w9, w8
	str	w8, [sp, #500]
	ldr	w8, [sp, #500]
	cbnz	w8, LBB1_843
; %bb.842:
	str	wzr, [sp, #504]
LBB1_843:
	ldr	w8, [sp, #508]
	ldr	w9, [sp, #504]
	ldr	w10, [sp, #500]
	str	w8, [sp, #524]
	str	w9, [sp, #520]
	str	w10, [sp, #516]
	ldr	w8, [sp, #524]
	ldr	w9, [sp, #520]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #516]
	add	w8, w8, w9
	str	w8, [sp, #512]
LBB1_844:                               ; %roundAndPackFloat32.exit10
	ldr	w8, [sp, #512]
	str	w8, [sp, #476]
LBB1_845:                               ; %addFloat32Sigs.exit
	ldr	w8, [sp, #476]
	str	w8, [sp, #40]
	b	LBB1_1010
LBB1_846:
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #28]
	str	w8, [sp, #80]
	str	w9, [sp, #76]
	str	w10, [sp, #72]
	ldr	w8, [sp, #80]
	str	w8, [sp, #432]
	ldr	w8, [sp, #432]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #56]
	ldr	w8, [sp, #80]
	str	w8, [sp, #428]
	ldr	w8, [sp, #428]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #68]
	ldr	w8, [sp, #76]
	str	w8, [sp, #424]
	ldr	w8, [sp, #424]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #52]
	ldr	w8, [sp, #76]
	str	w8, [sp, #420]
	ldr	w8, [sp, #420]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #64]
	ldr	w8, [sp, #68]
	ldr	w9, [sp, #64]
	sub	w8, w8, w9
	str	w8, [sp, #44]
	ldr	w8, [sp, #56]
	lsl	w8, w8, #7
	str	w8, [sp, #56]
	ldr	w8, [sp, #52]
	lsl	w8, w8, #7
	str	w8, [sp, #52]
	ldr	w8, [sp, #44]
	cmp	wzr, w8
	b.ge	LBB1_848
; %bb.847:
	ldr	w8, [sp, #68]
	cmp	w8, #255
	b.eq	LBB1_927
	b	LBB1_956
LBB1_848:
	ldr	w8, [sp, #44]
	tbz	w8, #31, LBB1_850
; %bb.849:
	ldr	w8, [sp, #64]
	cmp	w8, #255
	b.eq	LBB1_887
	b	LBB1_916
LBB1_850:
	ldr	w8, [sp, #68]
	cmp	w8, #255
	b.ne	LBB1_880
; %bb.851:
	ldr	w8, [sp, #56]
	ldr	w9, [sp, #52]
	orr	w8, w8, w9
	cbz	w8, LBB1_879
; %bb.852:
	ldr	w8, [sp, #80]
	ldr	w9, [sp, #76]
	str	w8, [sp, #392]
	str	w9, [sp, #388]
	ldr	w8, [sp, #392]
	str	w8, [sp, #416]
	ldr	w8, [sp, #416]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #384]
	ldr	w8, [sp, #392]
	str	w8, [sp, #412]
	ldr	w8, [sp, #412]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_854
; %bb.853:
	ldr	w8, [sp, #412]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_854:                               ; %float32_is_signaling_nan.exit9
	and	w8, w8, #0x1
	str	w8, [sp, #380]
	ldr	w8, [sp, #388]
	str	w8, [sp, #408]
	ldr	w8, [sp, #408]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #376]
	ldr	w8, [sp, #388]
	str	w8, [sp, #404]
	ldr	w8, [sp, #404]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_856
; %bb.855:
	ldr	w8, [sp, #404]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_856:                               ; %float32_is_signaling_nan.exit8
	and	w8, w8, #0x1
	str	w8, [sp, #372]
	ldr	w8, [sp, #392]
	orr	w8, w8, #0x400000
	str	w8, [sp, #392]
	ldr	w8, [sp, #388]
	orr	w8, w8, #0x400000
	str	w8, [sp, #388]
	ldr	w8, [sp, #380]
	ldr	w9, [sp, #372]
	orr	w8, w8, w9
	cbz	w8, LBB1_858
; %bb.857:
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
LBB1_858:
	ldr	w8, [sp, #380]
	cbz	w8, LBB1_865
; %bb.859:
	ldr	w8, [sp, #372]
	cbz	w8, LBB1_861
; %bb.860:
	b	LBB1_869
LBB1_861:
	ldr	w8, [sp, #376]
	cbz	w8, LBB1_863
; %bb.862:
	ldr	w8, [sp, #388]
	b	LBB1_864
LBB1_863:
	ldr	w8, [sp, #392]
LBB1_864:
	str	w8, [sp, #396]
	b	LBB1_878
LBB1_865:
	ldr	w8, [sp, #384]
	cbz	w8, LBB1_877
; %bb.866:
	ldr	w8, [sp, #372]
	ldr	w9, [sp, #376]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_868
; %bb.867:
	ldr	w8, [sp, #392]
	str	w8, [sp, #396]
	b	LBB1_878
LBB1_868:
	b	LBB1_869
LBB1_869:
	ldr	w8, [sp, #392]
	lsl	w8, w8, #1
	ldr	w9, [sp, #388]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_871
; %bb.870:
	ldr	w8, [sp, #388]
	str	w8, [sp, #396]
	b	LBB1_878
LBB1_871:
	ldr	w8, [sp, #388]
	lsl	w8, w8, #1
	ldr	w9, [sp, #392]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_873
; %bb.872:
	ldr	w8, [sp, #392]
	str	w8, [sp, #396]
	b	LBB1_878
LBB1_873:
	ldr	w8, [sp, #392]
	ldr	w9, [sp, #388]
	cmp	w8, w9
	b.hs	LBB1_875
; %bb.874:
	ldr	w8, [sp, #392]
	b	LBB1_876
LBB1_875:
	ldr	w8, [sp, #388]
LBB1_876:
	str	w8, [sp, #396]
	b	LBB1_878
LBB1_877:
	ldr	w8, [sp, #388]
	str	w8, [sp, #396]
LBB1_878:                               ; %propagateFloat32NaN.exit7
	ldr	w8, [sp, #396]
	str	w8, [sp, #84]
	b	LBB1_1009
LBB1_879:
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
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #84]
	b	LBB1_1009
LBB1_880:
	ldr	w8, [sp, #68]
	cbnz	w8, LBB1_882
; %bb.881:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #68]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #64]
LBB1_882:
	ldr	w8, [sp, #52]
	ldr	w9, [sp, #56]
	cmp	w8, w9
	b.hs	LBB1_884
; %bb.883:
	b	LBB1_966
LBB1_884:
	ldr	w8, [sp, #56]
	ldr	w9, [sp, #52]
	cmp	w8, w9
	b.hs	LBB1_886
; %bb.885:
	b	LBB1_926
LBB1_886:
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #364]
	str	wzr, [sp, #360]
	str	wzr, [sp, #356]
	ldr	w8, [sp, #364]
	ldr	w9, [sp, #360]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #356]
	add	w8, w8, w9
	str	w8, [sp, #84]
	b	LBB1_1009
LBB1_887:
	ldr	w8, [sp, #52]
	cbz	w8, LBB1_915
; %bb.888:
	ldr	w8, [sp, #80]
	ldr	w9, [sp, #76]
	str	w8, [sp, #328]
	str	w9, [sp, #324]
	ldr	w8, [sp, #328]
	str	w8, [sp, #352]
	ldr	w8, [sp, #352]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #320]
	ldr	w8, [sp, #328]
	str	w8, [sp, #348]
	ldr	w8, [sp, #348]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_890
; %bb.889:
	ldr	w8, [sp, #348]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_890:                               ; %float32_is_signaling_nan.exit6
	and	w8, w8, #0x1
	str	w8, [sp, #316]
	ldr	w8, [sp, #324]
	str	w8, [sp, #344]
	ldr	w8, [sp, #344]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #312]
	ldr	w8, [sp, #324]
	str	w8, [sp, #340]
	ldr	w8, [sp, #340]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_892
; %bb.891:
	ldr	w8, [sp, #340]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_892:                               ; %float32_is_signaling_nan.exit5
	and	w8, w8, #0x1
	str	w8, [sp, #308]
	ldr	w8, [sp, #328]
	orr	w8, w8, #0x400000
	str	w8, [sp, #328]
	ldr	w8, [sp, #324]
	orr	w8, w8, #0x400000
	str	w8, [sp, #324]
	ldr	w8, [sp, #316]
	ldr	w9, [sp, #308]
	orr	w8, w8, w9
	cbz	w8, LBB1_894
; %bb.893:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #336]
	ldr	w8, [sp, #336]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_894:
	ldr	w8, [sp, #316]
	cbz	w8, LBB1_901
; %bb.895:
	ldr	w8, [sp, #308]
	cbz	w8, LBB1_897
; %bb.896:
	b	LBB1_905
LBB1_897:
	ldr	w8, [sp, #312]
	cbz	w8, LBB1_899
; %bb.898:
	ldr	w8, [sp, #324]
	b	LBB1_900
LBB1_899:
	ldr	w8, [sp, #328]
LBB1_900:
	str	w8, [sp, #332]
	b	LBB1_914
LBB1_901:
	ldr	w8, [sp, #320]
	cbz	w8, LBB1_913
; %bb.902:
	ldr	w8, [sp, #308]
	ldr	w9, [sp, #312]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_904
; %bb.903:
	ldr	w8, [sp, #328]
	str	w8, [sp, #332]
	b	LBB1_914
LBB1_904:
	b	LBB1_905
LBB1_905:
	ldr	w8, [sp, #328]
	lsl	w8, w8, #1
	ldr	w9, [sp, #324]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_907
; %bb.906:
	ldr	w8, [sp, #324]
	str	w8, [sp, #332]
	b	LBB1_914
LBB1_907:
	ldr	w8, [sp, #324]
	lsl	w8, w8, #1
	ldr	w9, [sp, #328]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_909
; %bb.908:
	ldr	w8, [sp, #328]
	str	w8, [sp, #332]
	b	LBB1_914
LBB1_909:
	ldr	w8, [sp, #328]
	ldr	w9, [sp, #324]
	cmp	w8, w9
	b.hs	LBB1_911
; %bb.910:
	ldr	w8, [sp, #328]
	b	LBB1_912
LBB1_911:
	ldr	w8, [sp, #324]
LBB1_912:
	str	w8, [sp, #332]
	b	LBB1_914
LBB1_913:
	ldr	w8, [sp, #324]
	str	w8, [sp, #332]
LBB1_914:                               ; %propagateFloat32NaN.exit4
	ldr	w8, [sp, #332]
	str	w8, [sp, #84]
	b	LBB1_1009
LBB1_915:
	ldr	w8, [sp, #72]
	eor	w8, w8, #0x1
	str	w8, [sp, #304]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #300]
	str	wzr, [sp, #296]
	ldr	w8, [sp, #304]
	ldr	w9, [sp, #300]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #296]
	add	w8, w8, w9
	str	w8, [sp, #84]
	b	LBB1_1009
LBB1_916:
	ldr	w8, [sp, #68]
	cbnz	w8, LBB1_918
; %bb.917:
	ldr	w8, [sp, #44]
	add	w8, w8, #1
	str	w8, [sp, #44]
	b	LBB1_919
LBB1_918:
	ldr	w8, [sp, #56]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #56]
LBB1_919:
	ldr	w8, [sp, #56]
	ldr	w9, [sp, #44]
	neg	w9, w9
	str	w8, [sp, #292]
	str	w9, [sp, #288]
	add	x8, sp, #56
	str	x8, [sp, #280]
	ldr	w8, [sp, #288]
	cbnz	w8, LBB1_921
; %bb.920:
	ldr	w8, [sp, #292]
	str	w8, [sp, #276]
	b	LBB1_925
LBB1_921:
	ldr	w8, [sp, #288]
	cmp	w8, #32
	b.ge	LBB1_923
; %bb.922:
	ldr	w8, [sp, #292]
	ldr	w9, [sp, #288]
	lsr	w8, w8, w9
	ldr	w9, [sp, #292]
	ldr	w10, [sp, #288]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #276]
	b	LBB1_924
LBB1_923:
	ldr	w8, [sp, #292]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #276]
LBB1_924:
	b	LBB1_925
LBB1_925:                               ; %shift32RightJamming.exit3
	ldr	w8, [sp, #276]
	ldr	x9, [sp, #280]
	str	w8, [x9]
	ldr	w8, [sp, #52]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #52]
LBB1_926:
	ldr	w8, [sp, #52]
	ldr	w9, [sp, #56]
	sub	w8, w8, w9
	str	w8, [sp, #48]
	ldr	w8, [sp, #64]
	str	w8, [sp, #60]
	ldr	w8, [sp, #72]
	eor	w8, w8, #0x1
	str	w8, [sp, #72]
	b	LBB1_967
LBB1_927:
	ldr	w8, [sp, #56]
	cbz	w8, LBB1_955
; %bb.928:
	ldr	w8, [sp, #80]
	ldr	w9, [sp, #76]
	str	w8, [sp, #248]
	str	w9, [sp, #244]
	ldr	w8, [sp, #248]
	str	w8, [sp, #272]
	ldr	w8, [sp, #272]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #240]
	ldr	w8, [sp, #248]
	str	w8, [sp, #268]
	ldr	w8, [sp, #268]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_930
; %bb.929:
	ldr	w8, [sp, #268]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_930:                               ; %float32_is_signaling_nan.exit2
	and	w8, w8, #0x1
	str	w8, [sp, #236]
	ldr	w8, [sp, #244]
	str	w8, [sp, #264]
	ldr	w8, [sp, #264]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #232]
	ldr	w8, [sp, #244]
	str	w8, [sp, #260]
	ldr	w8, [sp, #260]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_932
; %bb.931:
	ldr	w8, [sp, #260]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_932:                               ; %float32_is_signaling_nan.exit
	and	w8, w8, #0x1
	str	w8, [sp, #228]
	ldr	w8, [sp, #248]
	orr	w8, w8, #0x400000
	str	w8, [sp, #248]
	ldr	w8, [sp, #244]
	orr	w8, w8, #0x400000
	str	w8, [sp, #244]
	ldr	w8, [sp, #236]
	ldr	w9, [sp, #228]
	orr	w8, w8, w9
	cbz	w8, LBB1_934
; %bb.933:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #256]
	ldr	w8, [sp, #256]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_934:
	ldr	w8, [sp, #236]
	cbz	w8, LBB1_941
; %bb.935:
	ldr	w8, [sp, #228]
	cbz	w8, LBB1_937
; %bb.936:
	b	LBB1_945
LBB1_937:
	ldr	w8, [sp, #232]
	cbz	w8, LBB1_939
; %bb.938:
	ldr	w8, [sp, #244]
	b	LBB1_940
LBB1_939:
	ldr	w8, [sp, #248]
LBB1_940:
	str	w8, [sp, #252]
	b	LBB1_954
LBB1_941:
	ldr	w8, [sp, #240]
	cbz	w8, LBB1_953
; %bb.942:
	ldr	w8, [sp, #228]
	ldr	w9, [sp, #232]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_944
; %bb.943:
	ldr	w8, [sp, #248]
	str	w8, [sp, #252]
	b	LBB1_954
LBB1_944:
	b	LBB1_945
LBB1_945:
	ldr	w8, [sp, #248]
	lsl	w8, w8, #1
	ldr	w9, [sp, #244]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_947
; %bb.946:
	ldr	w8, [sp, #244]
	str	w8, [sp, #252]
	b	LBB1_954
LBB1_947:
	ldr	w8, [sp, #244]
	lsl	w8, w8, #1
	ldr	w9, [sp, #248]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_949
; %bb.948:
	ldr	w8, [sp, #248]
	str	w8, [sp, #252]
	b	LBB1_954
LBB1_949:
	ldr	w8, [sp, #248]
	ldr	w9, [sp, #244]
	cmp	w8, w9
	b.hs	LBB1_951
; %bb.950:
	ldr	w8, [sp, #248]
	b	LBB1_952
LBB1_951:
	ldr	w8, [sp, #244]
LBB1_952:
	str	w8, [sp, #252]
	b	LBB1_954
LBB1_953:
	ldr	w8, [sp, #244]
	str	w8, [sp, #252]
LBB1_954:                               ; %propagateFloat32NaN.exit
	ldr	w8, [sp, #252]
	str	w8, [sp, #84]
	b	LBB1_1009
LBB1_955:
	ldr	w8, [sp, #80]
	str	w8, [sp, #84]
	b	LBB1_1009
LBB1_956:
	ldr	w8, [sp, #64]
	cbnz	w8, LBB1_958
; %bb.957:
	ldr	w8, [sp, #44]
	sub	w8, w8, #1
	str	w8, [sp, #44]
	b	LBB1_959
LBB1_958:
	ldr	w8, [sp, #52]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #52]
LBB1_959:
	ldr	w8, [sp, #52]
	ldr	w9, [sp, #44]
	str	w8, [sp, #224]
	str	w9, [sp, #220]
	add	x8, sp, #52
	str	x8, [sp, #208]
	ldr	w8, [sp, #220]
	cbnz	w8, LBB1_961
; %bb.960:
	ldr	w8, [sp, #224]
	str	w8, [sp, #204]
	b	LBB1_965
LBB1_961:
	ldr	w8, [sp, #220]
	cmp	w8, #32
	b.ge	LBB1_963
; %bb.962:
	ldr	w8, [sp, #224]
	ldr	w9, [sp, #220]
	lsr	w8, w8, w9
	ldr	w9, [sp, #224]
	ldr	w10, [sp, #220]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #204]
	b	LBB1_964
LBB1_963:
	ldr	w8, [sp, #224]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #204]
LBB1_964:
	b	LBB1_965
LBB1_965:                               ; %shift32RightJamming.exit1
	ldr	w8, [sp, #204]
	ldr	x9, [sp, #208]
	str	w8, [x9]
	ldr	w8, [sp, #56]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #56]
LBB1_966:
	ldr	w8, [sp, #56]
	ldr	w9, [sp, #52]
	sub	w8, w8, w9
	str	w8, [sp, #48]
	ldr	w8, [sp, #68]
	str	w8, [sp, #60]
LBB1_967:
	ldr	w8, [sp, #60]
	sub	w8, w8, #1
	str	w8, [sp, #60]
	ldr	w8, [sp, #72]
	ldr	w9, [sp, #60]
	ldr	w10, [sp, #48]
	str	w8, [sp, #100]
	str	w9, [sp, #96]
	str	w10, [sp, #92]
	ldr	w8, [sp, #92]
	str	w8, [sp, #200]
	str	wzr, [sp, #196]
	ldr	w8, [sp, #200]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_969
; %bb.968:
	ldr	w8, [sp, #196]
	add	w8, w8, #16
	str	w8, [sp, #196]
	ldr	w8, [sp, #200]
	lsl	w8, w8, #16
	str	w8, [sp, #200]
LBB1_969:
	ldr	w8, [sp, #200]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_971
; %bb.970:
	ldr	w8, [sp, #196]
	add	w8, w8, #8
	str	w8, [sp, #196]
	ldr	w8, [sp, #200]
	lsl	w8, w8, #8
	str	w8, [sp, #200]
LBB1_971:                               ; %countLeadingZeros32.exit
	ldr	w8, [sp, #200]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #196]
	add	w8, w9, w8
	str	w8, [sp, #196]
	ldr	w8, [sp, #196]
	sub	w8, w8, #1
	str	w8, [sp, #88]
	ldr	w8, [sp, #100]
	ldr	w9, [sp, #96]
	ldr	w10, [sp, #88]
	sub	w9, w9, w10
	ldr	w10, [sp, #92]
	ldr	w11, [sp, #88]
	lsl	w10, w10, w11
	str	w8, [sp, #132]
	str	w9, [sp, #128]
	str	w10, [sp, #124]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #120]
	ldr	w8, [sp, #120]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #116]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #112]
	ldr	w8, [sp, #116]
	cbnz	w8, LBB1_983
; %bb.972:
	ldr	w8, [sp, #120]
	cmp	w8, #1
	b.ne	LBB1_974
; %bb.973:
	str	wzr, [sp, #112]
	b	LBB1_982
LBB1_974:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #112]
	ldr	w8, [sp, #132]
	cbz	w8, LBB1_978
; %bb.975:
	ldr	w8, [sp, #120]
	cmp	w8, #3
	b.ne	LBB1_977
; %bb.976:
	str	wzr, [sp, #112]
LBB1_977:
	b	LBB1_981
LBB1_978:
	ldr	w8, [sp, #120]
	cmp	w8, #2
	b.ne	LBB1_980
; %bb.979:
	str	wzr, [sp, #112]
LBB1_980:
	b	LBB1_981
LBB1_981:
	b	LBB1_982
LBB1_982:
	b	LBB1_983
LBB1_983:
	ldr	w8, [sp, #124]
	and	w8, w8, #0x7f
	str	w8, [sp, #108]
	ldr	w8, [sp, #128]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB1_1003
; %bb.984:
	ldr	w8, [sp, #128]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB1_987
; %bb.985:
	ldr	w8, [sp, #128]
	cmp	w8, #253
	b.ne	LBB1_988
; %bb.986:
	ldr	w8, [sp, #124]
	ldr	w9, [sp, #112]
	add	w8, w8, w9
	tbz	w8, #31, LBB1_988
LBB1_987:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #192]
	ldr	w8, [sp, #192]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #132]
	str	w8, [sp, #188]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #184]
	str	wzr, [sp, #180]
	ldr	w8, [sp, #188]
	ldr	w9, [sp, #184]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #180]
	add	w8, w8, w9
	ldr	w9, [sp, #112]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #136]
	b	LBB1_1008
LBB1_988:
	ldr	w8, [sp, #128]
	tbz	w8, #31, LBB1_1002
; %bb.989:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB1_992
; %bb.990:
	ldr	w9, [sp, #128]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB1_992
; %bb.991:
	ldr	w8, [sp, #124]
	ldr	w9, [sp, #112]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB1_992:
	and	w8, w8, #0x1
	str	w8, [sp, #104]
	ldr	w8, [sp, #124]
	ldr	w9, [sp, #128]
	neg	w9, w9
	str	w8, [sp, #176]
	str	w9, [sp, #172]
	add	x8, sp, #124
	str	x8, [sp, #160]
	ldr	w8, [sp, #172]
	cbnz	w8, LBB1_994
; %bb.993:
	ldr	w8, [sp, #176]
	str	w8, [sp, #156]
	b	LBB1_998
LBB1_994:
	ldr	w8, [sp, #172]
	cmp	w8, #32
	b.ge	LBB1_996
; %bb.995:
	ldr	w8, [sp, #176]
	ldr	w9, [sp, #172]
	lsr	w8, w8, w9
	ldr	w9, [sp, #176]
	ldr	w10, [sp, #172]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #156]
	b	LBB1_997
LBB1_996:
	ldr	w8, [sp, #176]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #156]
LBB1_997:
	b	LBB1_998
LBB1_998:                               ; %shift32RightJamming.exit
	ldr	w8, [sp, #156]
	ldr	x9, [sp, #160]
	str	w8, [x9]
	str	wzr, [sp, #128]
	ldr	w8, [sp, #124]
	and	w8, w8, #0x7f
	str	w8, [sp, #108]
	ldr	w8, [sp, #104]
	cbz	w8, LBB1_1001
; %bb.999:
	ldr	w8, [sp, #108]
	cbz	w8, LBB1_1001
; %bb.1000:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #152]
	ldr	w8, [sp, #152]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_1001:
	b	LBB1_1002
LBB1_1002:
	b	LBB1_1003
LBB1_1003:
	ldr	w8, [sp, #108]
	cbz	w8, LBB1_1005
; %bb.1004:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_1005:
	ldr	w8, [sp, #124]
	ldr	w9, [sp, #112]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #124]
	ldr	w8, [sp, #108]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #116]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #124]
	and	w8, w9, w8
	str	w8, [sp, #124]
	ldr	w8, [sp, #124]
	cbnz	w8, LBB1_1007
; %bb.1006:
	str	wzr, [sp, #128]
LBB1_1007:
	ldr	w8, [sp, #132]
	ldr	w9, [sp, #128]
	ldr	w10, [sp, #124]
	str	w8, [sp, #148]
	str	w9, [sp, #144]
	str	w10, [sp, #140]
	ldr	w8, [sp, #148]
	ldr	w9, [sp, #144]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #140]
	add	w8, w8, w9
	str	w8, [sp, #136]
LBB1_1008:                              ; %roundAndPackFloat32.exit
	ldr	w8, [sp, #136]
	str	w8, [sp, #84]
LBB1_1009:                              ; %subFloat32Sigs.exit
	ldr	w8, [sp, #84]
	str	w8, [sp, #40]
LBB1_1010:                              ; %float32_add.exit
	ldr	w8, [sp, #40]
	fmov	s0, w8
	add	sp, sp, #2896
	ldp	x28, x27, [sp], #16             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_intersectRaySphere             ; -- Begin function intersectRaySphere
	.p2align	2
_intersectRaySphere:                    ; @intersectRaySphere
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	sub	sp, sp, #3856
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	add	x19, sp, #224
	str	x0, [sp, #40]
	str	x1, [sp, #32]
	ldr	x8, [sp, #40]
	add	x0, x8, #12
	ldr	x8, [sp, #40]
	add	x1, x8, #12
	bl	_vectorDot
	str	s0, [sp, #28]
	ldr	x0, [sp, #40]
	ldr	x1, [sp, #32]
	bl	_vectorSub
	str	s0, [sp, #16]
	str	s1, [sp, #20]
	str	s2, [sp, #24]
	ldr	x8, [sp, #40]
	add	x0, x8, #12
	add	x1, sp, #16
	bl	_vectorDot
	fmov	w8, s0
	mov	w9, #1073741824                 ; =0x40000000
	str	w9, [sp, #3464]
	str	w8, [sp, #3460]
	ldr	w8, [sp, #3464]
	stur	w8, [x29, #-20]
	ldur	w8, [x29, #-20]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #3432]
	ldr	w8, [sp, #3464]
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-24]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #3444]
	ldr	w8, [sp, #3464]
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-28]
	lsr	w8, w8, #31
	str	w8, [sp, #3456]
	ldr	w8, [sp, #3460]
	stur	w8, [x29, #-32]
	ldur	w8, [x29, #-32]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #3428]
	ldr	w8, [sp, #3460]
	stur	w8, [x29, #-36]
	ldur	w8, [x29, #-36]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #3440]
	ldr	w8, [sp, #3460]
	stur	w8, [x29, #-40]
	ldur	w8, [x29, #-40]
	lsr	w8, w8, #31
	str	w8, [sp, #3452]
	ldr	w8, [sp, #3456]
	ldr	w9, [sp, #3452]
	eor	w8, w8, w9
	str	w8, [sp, #3448]
	ldr	w8, [sp, #3444]
	cmp	w8, #255
	b.ne	LBB2_34
; %bb.1:
	ldr	w8, [sp, #3432]
	cbnz	w8, LBB2_4
; %bb.2:
	ldr	w8, [sp, #3440]
	cmp	w8, #255
	b.ne	LBB2_31
; %bb.3:
	ldr	w8, [sp, #3428]
	cbz	w8, LBB2_31
LBB2_4:
	ldr	w8, [sp, #3464]
	ldr	w9, [sp, #3460]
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
	b.ne	LBB2_6
; %bb.5:
	ldur	w8, [x29, #-48]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_6:                                 ; %float32_is_signaling_nan.exit106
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
	b.ne	LBB2_8
; %bb.7:
	ldur	w8, [x29, #-56]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_8:                                 ; %float32_is_signaling_nan.exit105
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
	cbz	w8, LBB2_10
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
LBB2_10:
	ldur	w8, [x29, #-80]
	cbz	w8, LBB2_17
; %bb.11:
	ldur	w8, [x29, #-88]
	cbz	w8, LBB2_13
; %bb.12:
	b	LBB2_21
LBB2_13:
	ldur	w8, [x29, #-84]
	cbz	w8, LBB2_15
; %bb.14:
	ldur	w8, [x29, #-72]
	b	LBB2_16
LBB2_15:
	ldur	w8, [x29, #-68]
LBB2_16:
	stur	w8, [x29, #-64]
	b	LBB2_30
LBB2_17:
	ldur	w8, [x29, #-76]
	cbz	w8, LBB2_29
; %bb.18:
	ldur	w8, [x29, #-88]
	ldur	w9, [x29, #-84]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_20
; %bb.19:
	ldur	w8, [x29, #-68]
	stur	w8, [x29, #-64]
	b	LBB2_30
LBB2_20:
	b	LBB2_21
LBB2_21:
	ldur	w8, [x29, #-68]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-72]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_23
; %bb.22:
	ldur	w8, [x29, #-72]
	stur	w8, [x29, #-64]
	b	LBB2_30
LBB2_23:
	ldur	w8, [x29, #-72]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-68]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_25
; %bb.24:
	ldur	w8, [x29, #-68]
	stur	w8, [x29, #-64]
	b	LBB2_30
LBB2_25:
	ldur	w8, [x29, #-68]
	ldur	w9, [x29, #-72]
	cmp	w8, w9
	b.hs	LBB2_27
; %bb.26:
	ldur	w8, [x29, #-68]
	b	LBB2_28
LBB2_27:
	ldur	w8, [x29, #-72]
LBB2_28:
	stur	w8, [x29, #-64]
	b	LBB2_30
LBB2_29:
	ldur	w8, [x29, #-72]
	stur	w8, [x29, #-64]
LBB2_30:                                ; %propagateFloat32NaN.exit104
	ldur	w8, [x29, #-64]
	str	w8, [sp, #3468]
	b	LBB2_122
LBB2_31:
	ldr	w8, [sp, #3440]
	ldr	w9, [sp, #3428]
	orr	w8, w8, w9
	cbnz	w8, LBB2_33
; %bb.32:
	mov	w8, #16                         ; =0x10
	stur	w8, [x29, #-92]
	ldur	w8, [x29, #-92]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #3468]
	b	LBB2_122
LBB2_33:
	ldr	w8, [sp, #3448]
	stur	w8, [x29, #-96]
	mov	w8, #255                        ; =0xff
	stur	w8, [x29, #-100]
	stur	wzr, [x29, #-104]
	ldur	w8, [x29, #-96]
	ldur	w9, [x29, #-100]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-104]
	add	w8, w8, w9
	str	w8, [sp, #3468]
	b	LBB2_122
LBB2_34:
	ldr	w8, [sp, #3440]
	cmp	w8, #255
	b.ne	LBB2_66
; %bb.35:
	ldr	w8, [sp, #3428]
	cbz	w8, LBB2_63
; %bb.36:
	ldr	w8, [sp, #3464]
	ldr	w9, [sp, #3460]
	stur	w8, [x29, #-132]
	stur	w9, [x29, #-136]
	ldur	w8, [x29, #-132]
	stur	w8, [x29, #-108]
	ldur	w8, [x29, #-108]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	stur	w8, [x29, #-140]
	ldur	w8, [x29, #-132]
	stur	w8, [x29, #-112]
	ldur	w8, [x29, #-112]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_38
; %bb.37:
	ldur	w8, [x29, #-112]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_38:                                ; %float32_is_signaling_nan.exit103
	and	w8, w8, #0x1
	stur	w8, [x29, #-144]
	ldur	w8, [x29, #-136]
	stur	w8, [x29, #-116]
	ldur	w8, [x29, #-116]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	stur	w8, [x29, #-148]
	ldur	w8, [x29, #-136]
	stur	w8, [x29, #-120]
	ldur	w8, [x29, #-120]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_40
; %bb.39:
	ldur	w8, [x29, #-120]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_40:                                ; %float32_is_signaling_nan.exit102
	and	w8, w8, #0x1
	stur	w8, [x29, #-152]
	ldur	w8, [x29, #-132]
	orr	w8, w8, #0x400000
	stur	w8, [x29, #-132]
	ldur	w8, [x29, #-136]
	orr	w8, w8, #0x400000
	stur	w8, [x29, #-136]
	ldur	w8, [x29, #-144]
	ldur	w9, [x29, #-152]
	orr	w8, w8, w9
	cbz	w8, LBB2_42
; %bb.41:
	mov	w8, #16                         ; =0x10
	stur	w8, [x29, #-124]
	ldur	w8, [x29, #-124]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_42:
	ldur	w8, [x29, #-144]
	cbz	w8, LBB2_49
; %bb.43:
	ldur	w8, [x29, #-152]
	cbz	w8, LBB2_45
; %bb.44:
	b	LBB2_53
LBB2_45:
	ldur	w8, [x29, #-148]
	cbz	w8, LBB2_47
; %bb.46:
	ldur	w8, [x29, #-136]
	b	LBB2_48
LBB2_47:
	ldur	w8, [x29, #-132]
LBB2_48:
	stur	w8, [x29, #-128]
	b	LBB2_62
LBB2_49:
	ldur	w8, [x29, #-140]
	cbz	w8, LBB2_61
; %bb.50:
	ldur	w8, [x29, #-152]
	ldur	w9, [x29, #-148]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_52
; %bb.51:
	ldur	w8, [x29, #-132]
	stur	w8, [x29, #-128]
	b	LBB2_62
LBB2_52:
	b	LBB2_53
LBB2_53:
	ldur	w8, [x29, #-132]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-136]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_55
; %bb.54:
	ldur	w8, [x29, #-136]
	stur	w8, [x29, #-128]
	b	LBB2_62
LBB2_55:
	ldur	w8, [x29, #-136]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-132]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_57
; %bb.56:
	ldur	w8, [x29, #-132]
	stur	w8, [x29, #-128]
	b	LBB2_62
LBB2_57:
	ldur	w8, [x29, #-132]
	ldur	w9, [x29, #-136]
	cmp	w8, w9
	b.hs	LBB2_59
; %bb.58:
	ldur	w8, [x29, #-132]
	b	LBB2_60
LBB2_59:
	ldur	w8, [x29, #-136]
LBB2_60:
	stur	w8, [x29, #-128]
	b	LBB2_62
LBB2_61:
	ldur	w8, [x29, #-136]
	stur	w8, [x29, #-128]
LBB2_62:                                ; %propagateFloat32NaN.exit101
	ldur	w8, [x29, #-128]
	str	w8, [sp, #3468]
	b	LBB2_122
LBB2_63:
	ldr	w8, [sp, #3444]
	ldr	w9, [sp, #3432]
	orr	w8, w8, w9
	cbnz	w8, LBB2_65
; %bb.64:
	mov	w8, #16                         ; =0x10
	stur	w8, [x29, #-156]
	ldur	w8, [x29, #-156]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #3468]
	b	LBB2_122
LBB2_65:
	ldr	w8, [sp, #3448]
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
	str	w8, [sp, #3468]
	b	LBB2_122
LBB2_66:
	ldr	w8, [sp, #3444]
	cbnz	w8, LBB2_74
; %bb.67:
	ldr	w8, [sp, #3432]
	cbnz	w8, LBB2_69
; %bb.68:
	ldr	w8, [sp, #3448]
	stur	w8, [x29, #-172]
	stur	wzr, [x29, #-176]
	stur	wzr, [x29, #-180]
	ldur	w8, [x29, #-172]
	ldur	w9, [x29, #-176]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-180]
	add	w8, w8, w9
	str	w8, [sp, #3468]
	b	LBB2_122
LBB2_69:
	ldr	w8, [sp, #3432]
	stur	w8, [x29, #-192]
	add	x8, sp, #3444
	str	x8, [x19, #3448]
	add	x8, sp, #3432
	str	x8, [x19, #3440]
	ldur	w8, [x29, #-192]
	stur	w8, [x29, #-184]
	stur	wzr, [x29, #-188]
	ldur	w8, [x29, #-184]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_71
; %bb.70:
	ldur	w8, [x29, #-188]
	add	w8, w8, #16
	stur	w8, [x29, #-188]
	ldur	w8, [x29, #-184]
	lsl	w8, w8, #16
	stur	w8, [x29, #-184]
LBB2_71:
	ldur	w8, [x29, #-184]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_73
; %bb.72:
	ldur	w8, [x29, #-188]
	add	w8, w8, #8
	stur	w8, [x29, #-188]
	ldur	w8, [x29, #-184]
	lsl	w8, w8, #8
	stur	w8, [x29, #-184]
LBB2_73:                                ; %countLeadingZeros32.exit100
	ldur	w8, [x29, #-184]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldur	w9, [x29, #-188]
	add	w8, w9, w8
	stur	w8, [x29, #-188]
	ldur	w8, [x29, #-188]
	sub	w8, w8, #8
	stur	w8, [x29, #-212]
	ldur	w8, [x29, #-192]
	ldur	w9, [x29, #-212]
	lsl	w8, w8, w9
	ldr	x9, [x19, #3440]
	str	w8, [x9]
	ldur	w8, [x29, #-212]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #3448]
	str	w8, [x9]
LBB2_74:
	ldr	w8, [sp, #3440]
	cbnz	w8, LBB2_82
; %bb.75:
	ldr	w8, [sp, #3428]
	cbnz	w8, LBB2_77
; %bb.76:
	ldr	w8, [sp, #3448]
	stur	w8, [x29, #-216]
	stur	wzr, [x29, #-220]
	stur	wzr, [x29, #-224]
	ldur	w8, [x29, #-216]
	ldur	w9, [x29, #-220]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-224]
	add	w8, w8, w9
	str	w8, [sp, #3468]
	b	LBB2_122
LBB2_77:
	ldr	w8, [sp, #3428]
	stur	w8, [x29, #-236]
	add	x8, sp, #3440
	str	x8, [x19, #3400]
	add	x8, sp, #3428
	str	x8, [x19, #3392]
	ldur	w8, [x29, #-236]
	stur	w8, [x29, #-228]
	stur	wzr, [x29, #-232]
	ldur	w8, [x29, #-228]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_79
; %bb.78:
	ldur	w8, [x29, #-232]
	add	w8, w8, #16
	stur	w8, [x29, #-232]
	ldur	w8, [x29, #-228]
	lsl	w8, w8, #16
	stur	w8, [x29, #-228]
LBB2_79:
	ldur	w8, [x29, #-228]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_81
; %bb.80:
	ldur	w8, [x29, #-232]
	add	w8, w8, #8
	stur	w8, [x29, #-232]
	ldur	w8, [x29, #-228]
	lsl	w8, w8, #8
	stur	w8, [x29, #-228]
LBB2_81:                                ; %countLeadingZeros32.exit99
	ldur	w8, [x29, #-228]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldur	w9, [x29, #-232]
	add	w8, w9, w8
	stur	w8, [x29, #-232]
	ldur	w8, [x29, #-232]
	sub	w8, w8, #8
	str	w8, [sp, #3612]
	ldur	w8, [x29, #-236]
	ldr	w9, [sp, #3612]
	lsl	w8, w8, w9
	ldr	x9, [x19, #3392]
	str	w8, [x9]
	ldr	w8, [sp, #3612]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #3400]
	str	w8, [x9]
LBB2_82:
	ldr	w8, [sp, #3444]
	ldr	w9, [sp, #3440]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #3436]
	ldr	w8, [sp, #3432]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #3432]
	ldr	w8, [sp, #3428]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #3428]
	ldr	w8, [sp, #3432]
	ldr	w9, [sp, #3428]
	str	w8, [sp, #3608]
	str	w9, [sp, #3604]
	add	x8, sp, #3424
	str	x8, [x19, #3368]
	add	x8, sp, #3420
	str	x8, [x19, #3360]
	ldr	w8, [sp, #3608]
	strh	w8, [sp, #3580]
	ldr	w8, [sp, #3608]
	lsr	w8, w8, #16
	strh	w8, [sp, #3582]
	ldr	w8, [sp, #3604]
	strh	w8, [sp, #3576]
	ldr	w8, [sp, #3604]
	lsr	w8, w8, #16
	strh	w8, [sp, #3578]
	ldrh	w8, [sp, #3580]
	ldrh	w9, [sp, #3576]
	mul	w8, w8, w9
	str	w8, [sp, #3560]
	ldrh	w8, [sp, #3580]
	ldrh	w9, [sp, #3578]
	mul	w8, w8, w9
	str	w8, [sp, #3568]
	ldrh	w8, [sp, #3582]
	ldrh	w9, [sp, #3576]
	mul	w8, w8, w9
	str	w8, [sp, #3564]
	ldrh	w8, [sp, #3582]
	ldrh	w9, [sp, #3578]
	mul	w8, w8, w9
	str	w8, [sp, #3572]
	ldr	w8, [sp, #3564]
	ldr	w9, [sp, #3568]
	add	w8, w9, w8
	str	w8, [sp, #3568]
	ldr	w8, [sp, #3568]
	ldr	w9, [sp, #3564]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #3568]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #3572]
	add	w8, w9, w8
	str	w8, [sp, #3572]
	ldr	w8, [sp, #3568]
	lsl	w8, w8, #16
	str	w8, [sp, #3568]
	ldr	w8, [sp, #3568]
	ldr	w9, [sp, #3560]
	add	w8, w9, w8
	str	w8, [sp, #3560]
	ldr	w8, [sp, #3560]
	ldr	w9, [sp, #3568]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #3572]
	add	w8, w9, w8
	str	w8, [sp, #3572]
	ldr	w8, [sp, #3560]
	ldr	x9, [x19, #3360]
	str	w8, [x9]
	ldr	w8, [sp, #3572]
	ldr	x9, [x19, #3368]
	str	w8, [x9]
	ldr	w8, [sp, #3420]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #3424]
	orr	w8, w9, w8
	str	w8, [sp, #3424]
	ldr	w8, [sp, #3424]
	cmp	wzr, w8, lsl #1
	b.gt	LBB2_84
; %bb.83:
	ldr	w8, [sp, #3424]
	lsl	w8, w8, #1
	str	w8, [sp, #3424]
	ldr	w8, [sp, #3436]
	sub	w8, w8, #1
	str	w8, [sp, #3436]
LBB2_84:
	ldr	w8, [sp, #3448]
	ldr	w9, [sp, #3436]
	ldr	w10, [sp, #3424]
	str	w8, [sp, #3500]
	str	w9, [sp, #3496]
	str	w10, [sp, #3492]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #3488]
	ldr	w8, [sp, #3488]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #3484]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #3480]
	ldr	w8, [sp, #3484]
	cbnz	w8, LBB2_96
; %bb.85:
	ldr	w8, [sp, #3488]
	cmp	w8, #1
	b.ne	LBB2_87
; %bb.86:
	str	wzr, [sp, #3480]
	b	LBB2_95
LBB2_87:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #3480]
	ldr	w8, [sp, #3500]
	cbz	w8, LBB2_91
; %bb.88:
	ldr	w8, [sp, #3488]
	cmp	w8, #3
	b.ne	LBB2_90
; %bb.89:
	str	wzr, [sp, #3480]
LBB2_90:
	b	LBB2_94
LBB2_91:
	ldr	w8, [sp, #3488]
	cmp	w8, #2
	b.ne	LBB2_93
; %bb.92:
	str	wzr, [sp, #3480]
LBB2_93:
	b	LBB2_94
LBB2_94:
	b	LBB2_95
LBB2_95:
	b	LBB2_96
LBB2_96:
	ldr	w8, [sp, #3492]
	and	w8, w8, #0x7f
	str	w8, [sp, #3476]
	ldr	w8, [sp, #3496]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB2_116
; %bb.97:
	ldr	w8, [sp, #3496]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB2_100
; %bb.98:
	ldr	w8, [sp, #3496]
	cmp	w8, #253
	b.ne	LBB2_101
; %bb.99:
	ldr	w8, [sp, #3492]
	ldr	w9, [sp, #3480]
	add	w8, w8, w9
	tbz	w8, #31, LBB2_101
LBB2_100:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #3556]
	ldr	w8, [sp, #3556]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #3500]
	str	w8, [sp, #3552]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #3548]
	str	wzr, [sp, #3544]
	ldr	w8, [sp, #3552]
	ldr	w9, [sp, #3548]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3544]
	add	w8, w8, w9
	ldr	w9, [sp, #3480]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #3504]
	b	LBB2_121
LBB2_101:
	ldr	w8, [sp, #3496]
	tbz	w8, #31, LBB2_115
; %bb.102:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB2_105
; %bb.103:
	ldr	w9, [sp, #3496]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB2_105
; %bb.104:
	ldr	w8, [sp, #3492]
	ldr	w9, [sp, #3480]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB2_105:
	and	w8, w8, #0x1
	str	w8, [sp, #3472]
	ldr	w8, [sp, #3492]
	ldr	w9, [sp, #3496]
	neg	w9, w9
	str	w8, [sp, #3540]
	str	w9, [sp, #3536]
	add	x8, sp, #3492
	str	x8, [x19, #3304]
	ldr	w8, [sp, #3536]
	cbnz	w8, LBB2_107
; %bb.106:
	ldr	w8, [sp, #3540]
	str	w8, [sp, #3524]
	b	LBB2_111
LBB2_107:
	ldr	w8, [sp, #3536]
	cmp	w8, #32
	b.ge	LBB2_109
; %bb.108:
	ldr	w8, [sp, #3540]
	ldr	w9, [sp, #3536]
	lsr	w8, w8, w9
	ldr	w9, [sp, #3540]
	ldr	w10, [sp, #3536]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #3524]
	b	LBB2_110
LBB2_109:
	ldr	w8, [sp, #3540]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #3524]
LBB2_110:
	b	LBB2_111
LBB2_111:                               ; %shift32RightJamming.exit98
	ldr	w8, [sp, #3524]
	ldr	x9, [x19, #3304]
	str	w8, [x9]
	str	wzr, [sp, #3496]
	ldr	w8, [sp, #3492]
	and	w8, w8, #0x7f
	str	w8, [sp, #3476]
	ldr	w8, [sp, #3472]
	cbz	w8, LBB2_114
; %bb.112:
	ldr	w8, [sp, #3476]
	cbz	w8, LBB2_114
; %bb.113:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #3520]
	ldr	w8, [sp, #3520]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_114:
	b	LBB2_115
LBB2_115:
	b	LBB2_116
LBB2_116:
	ldr	w8, [sp, #3476]
	cbz	w8, LBB2_118
; %bb.117:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_118:
	ldr	w8, [sp, #3492]
	ldr	w9, [sp, #3480]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #3492]
	ldr	w8, [sp, #3476]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #3484]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #3492]
	and	w8, w9, w8
	str	w8, [sp, #3492]
	ldr	w8, [sp, #3492]
	cbnz	w8, LBB2_120
; %bb.119:
	str	wzr, [sp, #3496]
LBB2_120:
	ldr	w8, [sp, #3500]
	ldr	w9, [sp, #3496]
	ldr	w10, [sp, #3492]
	str	w8, [sp, #3516]
	str	w9, [sp, #3512]
	str	w10, [sp, #3508]
	ldr	w8, [sp, #3516]
	ldr	w9, [sp, #3512]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3508]
	add	w8, w8, w9
	str	w8, [sp, #3504]
LBB2_121:                               ; %roundAndPackFloat32.exit97
	ldr	w8, [sp, #3504]
	str	w8, [sp, #3468]
LBB2_122:                               ; %float32_mul.exit96
	ldr	w8, [sp, #3468]
	fmov	s0, w8
	str	s0, [sp, #12]
	add	x0, sp, #16
	add	x1, sp, #16
	bl	_vectorDot
	ldr	x8, [sp, #32]
	ldr	s1, [x8, #12]
	ldr	x8, [sp, #32]
	ldr	s2, [x8, #12]
	fmov	w8, s1
	fmov	w9, s2
	str	w8, [sp, #3024]
	str	w9, [sp, #3020]
	ldr	w8, [sp, #3024]
	str	w8, [sp, #3416]
	ldr	w8, [sp, #3416]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2992]
	ldr	w8, [sp, #3024]
	str	w8, [sp, #3412]
	ldr	w8, [sp, #3412]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #3004]
	ldr	w8, [sp, #3024]
	str	w8, [sp, #3408]
	ldr	w8, [sp, #3408]
	lsr	w8, w8, #31
	str	w8, [sp, #3016]
	ldr	w8, [sp, #3020]
	str	w8, [sp, #3404]
	ldr	w8, [sp, #3404]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2988]
	ldr	w8, [sp, #3020]
	str	w8, [sp, #3400]
	ldr	w8, [sp, #3400]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #3000]
	ldr	w8, [sp, #3020]
	str	w8, [sp, #3396]
	ldr	w8, [sp, #3396]
	lsr	w8, w8, #31
	str	w8, [sp, #3012]
	ldr	w8, [sp, #3016]
	ldr	w9, [sp, #3012]
	eor	w8, w8, w9
	str	w8, [sp, #3008]
	ldr	w8, [sp, #3004]
	cmp	w8, #255
	b.ne	LBB2_156
; %bb.123:
	ldr	w8, [sp, #2992]
	cbnz	w8, LBB2_126
; %bb.124:
	ldr	w8, [sp, #3000]
	cmp	w8, #255
	b.ne	LBB2_153
; %bb.125:
	ldr	w8, [sp, #2988]
	cbz	w8, LBB2_153
LBB2_126:
	ldr	w8, [sp, #3024]
	ldr	w9, [sp, #3020]
	str	w8, [sp, #3368]
	str	w9, [sp, #3364]
	ldr	w8, [sp, #3368]
	str	w8, [sp, #3392]
	ldr	w8, [sp, #3392]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3360]
	ldr	w8, [sp, #3368]
	str	w8, [sp, #3388]
	ldr	w8, [sp, #3388]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_128
; %bb.127:
	ldr	w8, [sp, #3388]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_128:                               ; %float32_is_signaling_nan.exit95
	and	w8, w8, #0x1
	str	w8, [sp, #3356]
	ldr	w8, [sp, #3364]
	str	w8, [sp, #3384]
	ldr	w8, [sp, #3384]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3352]
	ldr	w8, [sp, #3364]
	str	w8, [sp, #3380]
	ldr	w8, [sp, #3380]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_130
; %bb.129:
	ldr	w8, [sp, #3380]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_130:                               ; %float32_is_signaling_nan.exit94
	and	w8, w8, #0x1
	str	w8, [sp, #3348]
	ldr	w8, [sp, #3368]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3368]
	ldr	w8, [sp, #3364]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3364]
	ldr	w8, [sp, #3356]
	ldr	w9, [sp, #3348]
	orr	w8, w8, w9
	cbz	w8, LBB2_132
; %bb.131:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3376]
	ldr	w8, [sp, #3376]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_132:
	ldr	w8, [sp, #3356]
	cbz	w8, LBB2_139
; %bb.133:
	ldr	w8, [sp, #3348]
	cbz	w8, LBB2_135
; %bb.134:
	b	LBB2_143
LBB2_135:
	ldr	w8, [sp, #3352]
	cbz	w8, LBB2_137
; %bb.136:
	ldr	w8, [sp, #3364]
	b	LBB2_138
LBB2_137:
	ldr	w8, [sp, #3368]
LBB2_138:
	str	w8, [sp, #3372]
	b	LBB2_152
LBB2_139:
	ldr	w8, [sp, #3360]
	cbz	w8, LBB2_151
; %bb.140:
	ldr	w8, [sp, #3348]
	ldr	w9, [sp, #3352]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_142
; %bb.141:
	ldr	w8, [sp, #3368]
	str	w8, [sp, #3372]
	b	LBB2_152
LBB2_142:
	b	LBB2_143
LBB2_143:
	ldr	w8, [sp, #3368]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3364]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_145
; %bb.144:
	ldr	w8, [sp, #3364]
	str	w8, [sp, #3372]
	b	LBB2_152
LBB2_145:
	ldr	w8, [sp, #3364]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3368]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_147
; %bb.146:
	ldr	w8, [sp, #3368]
	str	w8, [sp, #3372]
	b	LBB2_152
LBB2_147:
	ldr	w8, [sp, #3368]
	ldr	w9, [sp, #3364]
	cmp	w8, w9
	b.hs	LBB2_149
; %bb.148:
	ldr	w8, [sp, #3368]
	b	LBB2_150
LBB2_149:
	ldr	w8, [sp, #3364]
LBB2_150:
	str	w8, [sp, #3372]
	b	LBB2_152
LBB2_151:
	ldr	w8, [sp, #3364]
	str	w8, [sp, #3372]
LBB2_152:                               ; %propagateFloat32NaN.exit93
	ldr	w8, [sp, #3372]
	str	w8, [sp, #3028]
	b	LBB2_244
LBB2_153:
	ldr	w8, [sp, #3000]
	ldr	w9, [sp, #2988]
	orr	w8, w8, w9
	cbnz	w8, LBB2_155
; %bb.154:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3344]
	ldr	w8, [sp, #3344]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #3028]
	b	LBB2_244
LBB2_155:
	ldr	w8, [sp, #3008]
	str	w8, [sp, #3340]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #3336]
	str	wzr, [sp, #3332]
	ldr	w8, [sp, #3340]
	ldr	w9, [sp, #3336]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3332]
	add	w8, w8, w9
	str	w8, [sp, #3028]
	b	LBB2_244
LBB2_156:
	ldr	w8, [sp, #3000]
	cmp	w8, #255
	b.ne	LBB2_188
; %bb.157:
	ldr	w8, [sp, #2988]
	cbz	w8, LBB2_185
; %bb.158:
	ldr	w8, [sp, #3024]
	ldr	w9, [sp, #3020]
	str	w8, [sp, #3304]
	str	w9, [sp, #3300]
	ldr	w8, [sp, #3304]
	str	w8, [sp, #3328]
	ldr	w8, [sp, #3328]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3296]
	ldr	w8, [sp, #3304]
	str	w8, [sp, #3324]
	ldr	w8, [sp, #3324]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_160
; %bb.159:
	ldr	w8, [sp, #3324]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_160:                               ; %float32_is_signaling_nan.exit92
	and	w8, w8, #0x1
	str	w8, [sp, #3292]
	ldr	w8, [sp, #3300]
	str	w8, [sp, #3320]
	ldr	w8, [sp, #3320]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3288]
	ldr	w8, [sp, #3300]
	str	w8, [sp, #3316]
	ldr	w8, [sp, #3316]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_162
; %bb.161:
	ldr	w8, [sp, #3316]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_162:                               ; %float32_is_signaling_nan.exit91
	and	w8, w8, #0x1
	str	w8, [sp, #3284]
	ldr	w8, [sp, #3304]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3304]
	ldr	w8, [sp, #3300]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3300]
	ldr	w8, [sp, #3292]
	ldr	w9, [sp, #3284]
	orr	w8, w8, w9
	cbz	w8, LBB2_164
; %bb.163:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3312]
	ldr	w8, [sp, #3312]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_164:
	ldr	w8, [sp, #3292]
	cbz	w8, LBB2_171
; %bb.165:
	ldr	w8, [sp, #3284]
	cbz	w8, LBB2_167
; %bb.166:
	b	LBB2_175
LBB2_167:
	ldr	w8, [sp, #3288]
	cbz	w8, LBB2_169
; %bb.168:
	ldr	w8, [sp, #3300]
	b	LBB2_170
LBB2_169:
	ldr	w8, [sp, #3304]
LBB2_170:
	str	w8, [sp, #3308]
	b	LBB2_184
LBB2_171:
	ldr	w8, [sp, #3296]
	cbz	w8, LBB2_183
; %bb.172:
	ldr	w8, [sp, #3284]
	ldr	w9, [sp, #3288]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_174
; %bb.173:
	ldr	w8, [sp, #3304]
	str	w8, [sp, #3308]
	b	LBB2_184
LBB2_174:
	b	LBB2_175
LBB2_175:
	ldr	w8, [sp, #3304]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3300]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_177
; %bb.176:
	ldr	w8, [sp, #3300]
	str	w8, [sp, #3308]
	b	LBB2_184
LBB2_177:
	ldr	w8, [sp, #3300]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3304]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_179
; %bb.178:
	ldr	w8, [sp, #3304]
	str	w8, [sp, #3308]
	b	LBB2_184
LBB2_179:
	ldr	w8, [sp, #3304]
	ldr	w9, [sp, #3300]
	cmp	w8, w9
	b.hs	LBB2_181
; %bb.180:
	ldr	w8, [sp, #3304]
	b	LBB2_182
LBB2_181:
	ldr	w8, [sp, #3300]
LBB2_182:
	str	w8, [sp, #3308]
	b	LBB2_184
LBB2_183:
	ldr	w8, [sp, #3300]
	str	w8, [sp, #3308]
LBB2_184:                               ; %propagateFloat32NaN.exit90
	ldr	w8, [sp, #3308]
	str	w8, [sp, #3028]
	b	LBB2_244
LBB2_185:
	ldr	w8, [sp, #3004]
	ldr	w9, [sp, #2992]
	orr	w8, w8, w9
	cbnz	w8, LBB2_187
; %bb.186:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3280]
	ldr	w8, [sp, #3280]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #3028]
	b	LBB2_244
LBB2_187:
	ldr	w8, [sp, #3008]
	str	w8, [sp, #3276]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #3272]
	str	wzr, [sp, #3268]
	ldr	w8, [sp, #3276]
	ldr	w9, [sp, #3272]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3268]
	add	w8, w8, w9
	str	w8, [sp, #3028]
	b	LBB2_244
LBB2_188:
	ldr	w8, [sp, #3004]
	cbnz	w8, LBB2_196
; %bb.189:
	ldr	w8, [sp, #2992]
	cbnz	w8, LBB2_191
; %bb.190:
	ldr	w8, [sp, #3008]
	str	w8, [sp, #3264]
	str	wzr, [sp, #3260]
	str	wzr, [sp, #3256]
	ldr	w8, [sp, #3264]
	ldr	w9, [sp, #3260]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3256]
	add	w8, w8, w9
	str	w8, [sp, #3028]
	b	LBB2_244
LBB2_191:
	ldr	w8, [sp, #2992]
	str	w8, [sp, #3244]
	add	x8, sp, #3004
	str	x8, [x19, #3008]
	add	x8, sp, #2992
	str	x8, [x19, #3000]
	ldr	w8, [sp, #3244]
	str	w8, [sp, #3252]
	str	wzr, [sp, #3248]
	ldr	w8, [sp, #3252]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_193
; %bb.192:
	ldr	w8, [sp, #3248]
	add	w8, w8, #16
	str	w8, [sp, #3248]
	ldr	w8, [sp, #3252]
	lsl	w8, w8, #16
	str	w8, [sp, #3252]
LBB2_193:
	ldr	w8, [sp, #3252]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_195
; %bb.194:
	ldr	w8, [sp, #3248]
	add	w8, w8, #8
	str	w8, [sp, #3248]
	ldr	w8, [sp, #3252]
	lsl	w8, w8, #8
	str	w8, [sp, #3252]
LBB2_195:                               ; %countLeadingZeros32.exit89
	ldr	w8, [sp, #3252]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #3248]
	add	w8, w9, w8
	str	w8, [sp, #3248]
	ldr	w8, [sp, #3248]
	sub	w8, w8, #8
	str	w8, [sp, #3220]
	ldr	w8, [sp, #3244]
	ldr	w9, [sp, #3220]
	lsl	w8, w8, w9
	ldr	x9, [x19, #3000]
	str	w8, [x9]
	ldr	w8, [sp, #3220]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #3008]
	str	w8, [x9]
LBB2_196:
	ldr	w8, [sp, #3000]
	cbnz	w8, LBB2_204
; %bb.197:
	ldr	w8, [sp, #2988]
	cbnz	w8, LBB2_199
; %bb.198:
	ldr	w8, [sp, #3008]
	str	w8, [sp, #3216]
	str	wzr, [sp, #3212]
	str	wzr, [sp, #3208]
	ldr	w8, [sp, #3216]
	ldr	w9, [sp, #3212]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3208]
	add	w8, w8, w9
	str	w8, [sp, #3028]
	b	LBB2_244
LBB2_199:
	ldr	w8, [sp, #2988]
	str	w8, [sp, #3196]
	add	x8, sp, #3000
	str	x8, [x19, #2960]
	add	x8, sp, #2988
	str	x8, [x19, #2952]
	ldr	w8, [sp, #3196]
	str	w8, [sp, #3204]
	str	wzr, [sp, #3200]
	ldr	w8, [sp, #3204]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_201
; %bb.200:
	ldr	w8, [sp, #3200]
	add	w8, w8, #16
	str	w8, [sp, #3200]
	ldr	w8, [sp, #3204]
	lsl	w8, w8, #16
	str	w8, [sp, #3204]
LBB2_201:
	ldr	w8, [sp, #3204]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_203
; %bb.202:
	ldr	w8, [sp, #3200]
	add	w8, w8, #8
	str	w8, [sp, #3200]
	ldr	w8, [sp, #3204]
	lsl	w8, w8, #8
	str	w8, [sp, #3204]
LBB2_203:                               ; %countLeadingZeros32.exit88
	ldr	w8, [sp, #3204]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #3200]
	add	w8, w9, w8
	str	w8, [sp, #3200]
	ldr	w8, [sp, #3200]
	sub	w8, w8, #8
	str	w8, [sp, #3172]
	ldr	w8, [sp, #3196]
	ldr	w9, [sp, #3172]
	lsl	w8, w8, w9
	ldr	x9, [x19, #2952]
	str	w8, [x9]
	ldr	w8, [sp, #3172]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #2960]
	str	w8, [x9]
LBB2_204:
	ldr	w8, [sp, #3004]
	ldr	w9, [sp, #3000]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #2996]
	ldr	w8, [sp, #2992]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #2992]
	ldr	w8, [sp, #2988]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #2988]
	ldr	w8, [sp, #2992]
	ldr	w9, [sp, #2988]
	str	w8, [sp, #3168]
	str	w9, [sp, #3164]
	add	x8, sp, #2984
	str	x8, [x19, #2928]
	add	x8, sp, #2980
	str	x8, [x19, #2920]
	ldr	w8, [sp, #3168]
	strh	w8, [sp, #3140]
	ldr	w8, [sp, #3168]
	lsr	w8, w8, #16
	strh	w8, [sp, #3142]
	ldr	w8, [sp, #3164]
	strh	w8, [sp, #3136]
	ldr	w8, [sp, #3164]
	lsr	w8, w8, #16
	strh	w8, [sp, #3138]
	ldrh	w8, [sp, #3140]
	ldrh	w9, [sp, #3136]
	mul	w8, w8, w9
	str	w8, [sp, #3120]
	ldrh	w8, [sp, #3140]
	ldrh	w9, [sp, #3138]
	mul	w8, w8, w9
	str	w8, [sp, #3128]
	ldrh	w8, [sp, #3142]
	ldrh	w9, [sp, #3136]
	mul	w8, w8, w9
	str	w8, [sp, #3124]
	ldrh	w8, [sp, #3142]
	ldrh	w9, [sp, #3138]
	mul	w8, w8, w9
	str	w8, [sp, #3132]
	ldr	w8, [sp, #3124]
	ldr	w9, [sp, #3128]
	add	w8, w9, w8
	str	w8, [sp, #3128]
	ldr	w8, [sp, #3128]
	ldr	w9, [sp, #3124]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #3128]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #3132]
	add	w8, w9, w8
	str	w8, [sp, #3132]
	ldr	w8, [sp, #3128]
	lsl	w8, w8, #16
	str	w8, [sp, #3128]
	ldr	w8, [sp, #3128]
	ldr	w9, [sp, #3120]
	add	w8, w9, w8
	str	w8, [sp, #3120]
	ldr	w8, [sp, #3120]
	ldr	w9, [sp, #3128]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #3132]
	add	w8, w9, w8
	str	w8, [sp, #3132]
	ldr	w8, [sp, #3120]
	ldr	x9, [x19, #2920]
	str	w8, [x9]
	ldr	w8, [sp, #3132]
	ldr	x9, [x19, #2928]
	str	w8, [x9]
	ldr	w8, [sp, #2980]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #2984]
	orr	w8, w9, w8
	str	w8, [sp, #2984]
	ldr	w8, [sp, #2984]
	cmp	wzr, w8, lsl #1
	b.gt	LBB2_206
; %bb.205:
	ldr	w8, [sp, #2984]
	lsl	w8, w8, #1
	str	w8, [sp, #2984]
	ldr	w8, [sp, #2996]
	sub	w8, w8, #1
	str	w8, [sp, #2996]
LBB2_206:
	ldr	w8, [sp, #3008]
	ldr	w9, [sp, #2996]
	ldr	w10, [sp, #2984]
	str	w8, [sp, #3060]
	str	w9, [sp, #3056]
	str	w10, [sp, #3052]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #3048]
	ldr	w8, [sp, #3048]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #3044]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #3040]
	ldr	w8, [sp, #3044]
	cbnz	w8, LBB2_218
; %bb.207:
	ldr	w8, [sp, #3048]
	cmp	w8, #1
	b.ne	LBB2_209
; %bb.208:
	str	wzr, [sp, #3040]
	b	LBB2_217
LBB2_209:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #3040]
	ldr	w8, [sp, #3060]
	cbz	w8, LBB2_213
; %bb.210:
	ldr	w8, [sp, #3048]
	cmp	w8, #3
	b.ne	LBB2_212
; %bb.211:
	str	wzr, [sp, #3040]
LBB2_212:
	b	LBB2_216
LBB2_213:
	ldr	w8, [sp, #3048]
	cmp	w8, #2
	b.ne	LBB2_215
; %bb.214:
	str	wzr, [sp, #3040]
LBB2_215:
	b	LBB2_216
LBB2_216:
	b	LBB2_217
LBB2_217:
	b	LBB2_218
LBB2_218:
	ldr	w8, [sp, #3052]
	and	w8, w8, #0x7f
	str	w8, [sp, #3036]
	ldr	w8, [sp, #3056]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB2_238
; %bb.219:
	ldr	w8, [sp, #3056]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB2_222
; %bb.220:
	ldr	w8, [sp, #3056]
	cmp	w8, #253
	b.ne	LBB2_223
; %bb.221:
	ldr	w8, [sp, #3052]
	ldr	w9, [sp, #3040]
	add	w8, w8, w9
	tbz	w8, #31, LBB2_223
LBB2_222:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #3116]
	ldr	w8, [sp, #3116]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #3060]
	str	w8, [sp, #3112]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #3108]
	str	wzr, [sp, #3104]
	ldr	w8, [sp, #3112]
	ldr	w9, [sp, #3108]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3104]
	add	w8, w8, w9
	ldr	w9, [sp, #3040]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #3064]
	b	LBB2_243
LBB2_223:
	ldr	w8, [sp, #3056]
	tbz	w8, #31, LBB2_237
; %bb.224:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB2_227
; %bb.225:
	ldr	w9, [sp, #3056]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB2_227
; %bb.226:
	ldr	w8, [sp, #3052]
	ldr	w9, [sp, #3040]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB2_227:
	and	w8, w8, #0x1
	str	w8, [sp, #3032]
	ldr	w8, [sp, #3052]
	ldr	w9, [sp, #3056]
	neg	w9, w9
	str	w8, [sp, #3100]
	str	w9, [sp, #3096]
	add	x8, sp, #3052
	str	x8, [x19, #2864]
	ldr	w8, [sp, #3096]
	cbnz	w8, LBB2_229
; %bb.228:
	ldr	w8, [sp, #3100]
	str	w8, [sp, #3084]
	b	LBB2_233
LBB2_229:
	ldr	w8, [sp, #3096]
	cmp	w8, #32
	b.ge	LBB2_231
; %bb.230:
	ldr	w8, [sp, #3100]
	ldr	w9, [sp, #3096]
	lsr	w8, w8, w9
	ldr	w9, [sp, #3100]
	ldr	w10, [sp, #3096]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #3084]
	b	LBB2_232
LBB2_231:
	ldr	w8, [sp, #3100]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #3084]
LBB2_232:
	b	LBB2_233
LBB2_233:                               ; %shift32RightJamming.exit87
	ldr	w8, [sp, #3084]
	ldr	x9, [x19, #2864]
	str	w8, [x9]
	str	wzr, [sp, #3056]
	ldr	w8, [sp, #3052]
	and	w8, w8, #0x7f
	str	w8, [sp, #3036]
	ldr	w8, [sp, #3032]
	cbz	w8, LBB2_236
; %bb.234:
	ldr	w8, [sp, #3036]
	cbz	w8, LBB2_236
; %bb.235:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #3080]
	ldr	w8, [sp, #3080]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_236:
	b	LBB2_237
LBB2_237:
	b	LBB2_238
LBB2_238:
	ldr	w8, [sp, #3036]
	cbz	w8, LBB2_240
; %bb.239:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_240:
	ldr	w8, [sp, #3052]
	ldr	w9, [sp, #3040]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #3052]
	ldr	w8, [sp, #3036]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #3044]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #3052]
	and	w8, w9, w8
	str	w8, [sp, #3052]
	ldr	w8, [sp, #3052]
	cbnz	w8, LBB2_242
; %bb.241:
	str	wzr, [sp, #3056]
LBB2_242:
	ldr	w8, [sp, #3060]
	ldr	w9, [sp, #3056]
	ldr	w10, [sp, #3052]
	str	w8, [sp, #3076]
	str	w9, [sp, #3072]
	str	w10, [sp, #3068]
	ldr	w8, [sp, #3076]
	ldr	w9, [sp, #3072]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3068]
	add	w8, w8, w9
	str	w8, [sp, #3064]
LBB2_243:                               ; %roundAndPackFloat32.exit86
	ldr	w8, [sp, #3064]
	str	w8, [sp, #3028]
LBB2_244:                               ; %float32_mul.exit85
	ldr	w8, [sp, #3028]
	fmov	s1, w8
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #2212]
	str	w9, [sp, #2208]
	ldr	w8, [sp, #2212]
	str	w8, [sp, #2976]
	ldr	w8, [sp, #2976]
	lsr	w8, w8, #31
	str	w8, [sp, #2204]
	ldr	w8, [sp, #2208]
	str	w8, [sp, #2972]
	ldr	w8, [sp, #2972]
	lsr	w8, w8, #31
	str	w8, [sp, #2200]
	ldr	w8, [sp, #2204]
	ldr	w9, [sp, #2200]
	cmp	w8, w9
	b.ne	LBB2_409
; %bb.245:
	ldr	w8, [sp, #2212]
	ldr	w9, [sp, #2208]
	ldr	w10, [sp, #2204]
	str	w8, [sp, #2616]
	str	w9, [sp, #2612]
	str	w10, [sp, #2608]
	ldr	w8, [sp, #2616]
	str	w8, [sp, #2968]
	ldr	w8, [sp, #2968]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2592]
	ldr	w8, [sp, #2616]
	str	w8, [sp, #2964]
	ldr	w8, [sp, #2964]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2604]
	ldr	w8, [sp, #2612]
	str	w8, [sp, #2960]
	ldr	w8, [sp, #2960]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2588]
	ldr	w8, [sp, #2612]
	str	w8, [sp, #2956]
	ldr	w8, [sp, #2956]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2600]
	ldr	w8, [sp, #2604]
	ldr	w9, [sp, #2600]
	sub	w8, w8, w9
	str	w8, [sp, #2580]
	ldr	w8, [sp, #2592]
	lsl	w8, w8, #7
	str	w8, [sp, #2592]
	ldr	w8, [sp, #2588]
	lsl	w8, w8, #7
	str	w8, [sp, #2588]
	ldr	w8, [sp, #2580]
	cmp	wzr, w8
	b.ge	LBB2_247
; %bb.246:
	ldr	w8, [sp, #2604]
	cmp	w8, #255
	b.eq	LBB2_326
	b	LBB2_355
LBB2_247:
	ldr	w8, [sp, #2580]
	tbz	w8, #31, LBB2_249
; %bb.248:
	ldr	w8, [sp, #2600]
	cmp	w8, #255
	b.eq	LBB2_286
	b	LBB2_315
LBB2_249:
	ldr	w8, [sp, #2604]
	cmp	w8, #255
	b.ne	LBB2_279
; %bb.250:
	ldr	w8, [sp, #2592]
	ldr	w9, [sp, #2588]
	orr	w8, w8, w9
	cbz	w8, LBB2_278
; %bb.251:
	ldr	w8, [sp, #2616]
	ldr	w9, [sp, #2612]
	str	w8, [sp, #2928]
	str	w9, [sp, #2924]
	ldr	w8, [sp, #2928]
	str	w8, [sp, #2952]
	ldr	w8, [sp, #2952]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2920]
	ldr	w8, [sp, #2928]
	str	w8, [sp, #2948]
	ldr	w8, [sp, #2948]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_253
; %bb.252:
	ldr	w8, [sp, #2948]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_253:                               ; %float32_is_signaling_nan.exit84
	and	w8, w8, #0x1
	str	w8, [sp, #2916]
	ldr	w8, [sp, #2924]
	str	w8, [sp, #2944]
	ldr	w8, [sp, #2944]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2912]
	ldr	w8, [sp, #2924]
	str	w8, [sp, #2940]
	ldr	w8, [sp, #2940]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_255
; %bb.254:
	ldr	w8, [sp, #2940]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_255:                               ; %float32_is_signaling_nan.exit83
	and	w8, w8, #0x1
	str	w8, [sp, #2908]
	ldr	w8, [sp, #2928]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2928]
	ldr	w8, [sp, #2924]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2924]
	ldr	w8, [sp, #2916]
	ldr	w9, [sp, #2908]
	orr	w8, w8, w9
	cbz	w8, LBB2_257
; %bb.256:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2936]
	ldr	w8, [sp, #2936]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_257:
	ldr	w8, [sp, #2916]
	cbz	w8, LBB2_264
; %bb.258:
	ldr	w8, [sp, #2908]
	cbz	w8, LBB2_260
; %bb.259:
	b	LBB2_268
LBB2_260:
	ldr	w8, [sp, #2912]
	cbz	w8, LBB2_262
; %bb.261:
	ldr	w8, [sp, #2924]
	b	LBB2_263
LBB2_262:
	ldr	w8, [sp, #2928]
LBB2_263:
	str	w8, [sp, #2932]
	b	LBB2_277
LBB2_264:
	ldr	w8, [sp, #2920]
	cbz	w8, LBB2_276
; %bb.265:
	ldr	w8, [sp, #2908]
	ldr	w9, [sp, #2912]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_267
; %bb.266:
	ldr	w8, [sp, #2928]
	str	w8, [sp, #2932]
	b	LBB2_277
LBB2_267:
	b	LBB2_268
LBB2_268:
	ldr	w8, [sp, #2928]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2924]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_270
; %bb.269:
	ldr	w8, [sp, #2924]
	str	w8, [sp, #2932]
	b	LBB2_277
LBB2_270:
	ldr	w8, [sp, #2924]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2928]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_272
; %bb.271:
	ldr	w8, [sp, #2928]
	str	w8, [sp, #2932]
	b	LBB2_277
LBB2_272:
	ldr	w8, [sp, #2928]
	ldr	w9, [sp, #2924]
	cmp	w8, w9
	b.hs	LBB2_274
; %bb.273:
	ldr	w8, [sp, #2928]
	b	LBB2_275
LBB2_274:
	ldr	w8, [sp, #2924]
LBB2_275:
	str	w8, [sp, #2932]
	b	LBB2_277
LBB2_276:
	ldr	w8, [sp, #2924]
	str	w8, [sp, #2932]
LBB2_277:                               ; %propagateFloat32NaN.exit82
	ldr	w8, [sp, #2932]
	str	w8, [sp, #2620]
	b	LBB2_408
LBB2_278:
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
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #2620]
	b	LBB2_408
LBB2_279:
	ldr	w8, [sp, #2604]
	cbnz	w8, LBB2_281
; %bb.280:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #2604]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #2600]
LBB2_281:
	ldr	w8, [sp, #2588]
	ldr	w9, [sp, #2592]
	cmp	w8, w9
	b.hs	LBB2_283
; %bb.282:
	b	LBB2_365
LBB2_283:
	ldr	w8, [sp, #2592]
	ldr	w9, [sp, #2588]
	cmp	w8, w9
	b.hs	LBB2_285
; %bb.284:
	b	LBB2_325
LBB2_285:
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2900]
	str	wzr, [sp, #2896]
	str	wzr, [sp, #2892]
	ldr	w8, [sp, #2900]
	ldr	w9, [sp, #2896]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2892]
	add	w8, w8, w9
	str	w8, [sp, #2620]
	b	LBB2_408
LBB2_286:
	ldr	w8, [sp, #2588]
	cbz	w8, LBB2_314
; %bb.287:
	ldr	w8, [sp, #2616]
	ldr	w9, [sp, #2612]
	str	w8, [sp, #2864]
	str	w9, [sp, #2860]
	ldr	w8, [sp, #2864]
	str	w8, [sp, #2888]
	ldr	w8, [sp, #2888]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2856]
	ldr	w8, [sp, #2864]
	str	w8, [sp, #2884]
	ldr	w8, [sp, #2884]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_289
; %bb.288:
	ldr	w8, [sp, #2884]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_289:                               ; %float32_is_signaling_nan.exit81
	and	w8, w8, #0x1
	str	w8, [sp, #2852]
	ldr	w8, [sp, #2860]
	str	w8, [sp, #2880]
	ldr	w8, [sp, #2880]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2848]
	ldr	w8, [sp, #2860]
	str	w8, [sp, #2876]
	ldr	w8, [sp, #2876]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_291
; %bb.290:
	ldr	w8, [sp, #2876]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_291:                               ; %float32_is_signaling_nan.exit80
	and	w8, w8, #0x1
	str	w8, [sp, #2844]
	ldr	w8, [sp, #2864]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2864]
	ldr	w8, [sp, #2860]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2860]
	ldr	w8, [sp, #2852]
	ldr	w9, [sp, #2844]
	orr	w8, w8, w9
	cbz	w8, LBB2_293
; %bb.292:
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
LBB2_293:
	ldr	w8, [sp, #2852]
	cbz	w8, LBB2_300
; %bb.294:
	ldr	w8, [sp, #2844]
	cbz	w8, LBB2_296
; %bb.295:
	b	LBB2_304
LBB2_296:
	ldr	w8, [sp, #2848]
	cbz	w8, LBB2_298
; %bb.297:
	ldr	w8, [sp, #2860]
	b	LBB2_299
LBB2_298:
	ldr	w8, [sp, #2864]
LBB2_299:
	str	w8, [sp, #2868]
	b	LBB2_313
LBB2_300:
	ldr	w8, [sp, #2856]
	cbz	w8, LBB2_312
; %bb.301:
	ldr	w8, [sp, #2844]
	ldr	w9, [sp, #2848]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_303
; %bb.302:
	ldr	w8, [sp, #2864]
	str	w8, [sp, #2868]
	b	LBB2_313
LBB2_303:
	b	LBB2_304
LBB2_304:
	ldr	w8, [sp, #2864]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2860]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_306
; %bb.305:
	ldr	w8, [sp, #2860]
	str	w8, [sp, #2868]
	b	LBB2_313
LBB2_306:
	ldr	w8, [sp, #2860]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2864]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_308
; %bb.307:
	ldr	w8, [sp, #2864]
	str	w8, [sp, #2868]
	b	LBB2_313
LBB2_308:
	ldr	w8, [sp, #2864]
	ldr	w9, [sp, #2860]
	cmp	w8, w9
	b.hs	LBB2_310
; %bb.309:
	ldr	w8, [sp, #2864]
	b	LBB2_311
LBB2_310:
	ldr	w8, [sp, #2860]
LBB2_311:
	str	w8, [sp, #2868]
	b	LBB2_313
LBB2_312:
	ldr	w8, [sp, #2860]
	str	w8, [sp, #2868]
LBB2_313:                               ; %propagateFloat32NaN.exit79
	ldr	w8, [sp, #2868]
	str	w8, [sp, #2620]
	b	LBB2_408
LBB2_314:
	ldr	w8, [sp, #2608]
	eor	w8, w8, #0x1
	str	w8, [sp, #2840]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2836]
	str	wzr, [sp, #2832]
	ldr	w8, [sp, #2840]
	ldr	w9, [sp, #2836]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2832]
	add	w8, w8, w9
	str	w8, [sp, #2620]
	b	LBB2_408
LBB2_315:
	ldr	w8, [sp, #2604]
	cbnz	w8, LBB2_317
; %bb.316:
	ldr	w8, [sp, #2580]
	add	w8, w8, #1
	str	w8, [sp, #2580]
	b	LBB2_318
LBB2_317:
	ldr	w8, [sp, #2592]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2592]
LBB2_318:
	ldr	w8, [sp, #2592]
	ldr	w9, [sp, #2580]
	neg	w9, w9
	str	w8, [sp, #2828]
	str	w9, [sp, #2824]
	add	x8, sp, #2592
	str	x8, [x19, #2592]
	ldr	w8, [sp, #2824]
	cbnz	w8, LBB2_320
; %bb.319:
	ldr	w8, [sp, #2828]
	str	w8, [sp, #2812]
	b	LBB2_324
LBB2_320:
	ldr	w8, [sp, #2824]
	cmp	w8, #32
	b.ge	LBB2_322
; %bb.321:
	ldr	w8, [sp, #2828]
	ldr	w9, [sp, #2824]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2828]
	ldr	w10, [sp, #2824]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2812]
	b	LBB2_323
LBB2_322:
	ldr	w8, [sp, #2828]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2812]
LBB2_323:
	b	LBB2_324
LBB2_324:                               ; %shift32RightJamming.exit78
	ldr	w8, [sp, #2812]
	ldr	x9, [x19, #2592]
	str	w8, [x9]
	ldr	w8, [sp, #2588]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2588]
LBB2_325:
	ldr	w8, [sp, #2588]
	ldr	w9, [sp, #2592]
	sub	w8, w8, w9
	str	w8, [sp, #2584]
	ldr	w8, [sp, #2600]
	str	w8, [sp, #2596]
	ldr	w8, [sp, #2608]
	eor	w8, w8, #0x1
	str	w8, [sp, #2608]
	b	LBB2_366
LBB2_326:
	ldr	w8, [sp, #2592]
	cbz	w8, LBB2_354
; %bb.327:
	ldr	w8, [sp, #2616]
	ldr	w9, [sp, #2612]
	str	w8, [sp, #2784]
	str	w9, [sp, #2780]
	ldr	w8, [sp, #2784]
	str	w8, [sp, #2808]
	ldr	w8, [sp, #2808]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2776]
	ldr	w8, [sp, #2784]
	str	w8, [sp, #2804]
	ldr	w8, [sp, #2804]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_329
; %bb.328:
	ldr	w8, [sp, #2804]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_329:                               ; %float32_is_signaling_nan.exit77
	and	w8, w8, #0x1
	str	w8, [sp, #2772]
	ldr	w8, [sp, #2780]
	str	w8, [sp, #2800]
	ldr	w8, [sp, #2800]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2768]
	ldr	w8, [sp, #2780]
	str	w8, [sp, #2796]
	ldr	w8, [sp, #2796]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_331
; %bb.330:
	ldr	w8, [sp, #2796]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_331:                               ; %float32_is_signaling_nan.exit76
	and	w8, w8, #0x1
	str	w8, [sp, #2764]
	ldr	w8, [sp, #2784]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2784]
	ldr	w8, [sp, #2780]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2780]
	ldr	w8, [sp, #2772]
	ldr	w9, [sp, #2764]
	orr	w8, w8, w9
	cbz	w8, LBB2_333
; %bb.332:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2792]
	ldr	w8, [sp, #2792]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_333:
	ldr	w8, [sp, #2772]
	cbz	w8, LBB2_340
; %bb.334:
	ldr	w8, [sp, #2764]
	cbz	w8, LBB2_336
; %bb.335:
	b	LBB2_344
LBB2_336:
	ldr	w8, [sp, #2768]
	cbz	w8, LBB2_338
; %bb.337:
	ldr	w8, [sp, #2780]
	b	LBB2_339
LBB2_338:
	ldr	w8, [sp, #2784]
LBB2_339:
	str	w8, [sp, #2788]
	b	LBB2_353
LBB2_340:
	ldr	w8, [sp, #2776]
	cbz	w8, LBB2_352
; %bb.341:
	ldr	w8, [sp, #2764]
	ldr	w9, [sp, #2768]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_343
; %bb.342:
	ldr	w8, [sp, #2784]
	str	w8, [sp, #2788]
	b	LBB2_353
LBB2_343:
	b	LBB2_344
LBB2_344:
	ldr	w8, [sp, #2784]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2780]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_346
; %bb.345:
	ldr	w8, [sp, #2780]
	str	w8, [sp, #2788]
	b	LBB2_353
LBB2_346:
	ldr	w8, [sp, #2780]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2784]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_348
; %bb.347:
	ldr	w8, [sp, #2784]
	str	w8, [sp, #2788]
	b	LBB2_353
LBB2_348:
	ldr	w8, [sp, #2784]
	ldr	w9, [sp, #2780]
	cmp	w8, w9
	b.hs	LBB2_350
; %bb.349:
	ldr	w8, [sp, #2784]
	b	LBB2_351
LBB2_350:
	ldr	w8, [sp, #2780]
LBB2_351:
	str	w8, [sp, #2788]
	b	LBB2_353
LBB2_352:
	ldr	w8, [sp, #2780]
	str	w8, [sp, #2788]
LBB2_353:                               ; %propagateFloat32NaN.exit75
	ldr	w8, [sp, #2788]
	str	w8, [sp, #2620]
	b	LBB2_408
LBB2_354:
	ldr	w8, [sp, #2616]
	str	w8, [sp, #2620]
	b	LBB2_408
LBB2_355:
	ldr	w8, [sp, #2600]
	cbnz	w8, LBB2_357
; %bb.356:
	ldr	w8, [sp, #2580]
	sub	w8, w8, #1
	str	w8, [sp, #2580]
	b	LBB2_358
LBB2_357:
	ldr	w8, [sp, #2588]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2588]
LBB2_358:
	ldr	w8, [sp, #2588]
	ldr	w9, [sp, #2580]
	str	w8, [sp, #2760]
	str	w9, [sp, #2756]
	add	x8, sp, #2588
	str	x8, [x19, #2520]
	ldr	w8, [sp, #2756]
	cbnz	w8, LBB2_360
; %bb.359:
	ldr	w8, [sp, #2760]
	str	w8, [sp, #2740]
	b	LBB2_364
LBB2_360:
	ldr	w8, [sp, #2756]
	cmp	w8, #32
	b.ge	LBB2_362
; %bb.361:
	ldr	w8, [sp, #2760]
	ldr	w9, [sp, #2756]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2760]
	ldr	w10, [sp, #2756]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2740]
	b	LBB2_363
LBB2_362:
	ldr	w8, [sp, #2760]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2740]
LBB2_363:
	b	LBB2_364
LBB2_364:                               ; %shift32RightJamming.exit74
	ldr	w8, [sp, #2740]
	ldr	x9, [x19, #2520]
	str	w8, [x9]
	ldr	w8, [sp, #2592]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2592]
LBB2_365:
	ldr	w8, [sp, #2592]
	ldr	w9, [sp, #2588]
	sub	w8, w8, w9
	str	w8, [sp, #2584]
	ldr	w8, [sp, #2604]
	str	w8, [sp, #2596]
LBB2_366:
	ldr	w8, [sp, #2596]
	sub	w8, w8, #1
	str	w8, [sp, #2596]
	ldr	w8, [sp, #2608]
	ldr	w9, [sp, #2596]
	ldr	w10, [sp, #2584]
	str	w8, [sp, #2636]
	str	w9, [sp, #2632]
	str	w10, [sp, #2628]
	ldr	w8, [sp, #2628]
	str	w8, [sp, #2736]
	str	wzr, [sp, #2732]
	ldr	w8, [sp, #2736]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_368
; %bb.367:
	ldr	w8, [sp, #2732]
	add	w8, w8, #16
	str	w8, [sp, #2732]
	ldr	w8, [sp, #2736]
	lsl	w8, w8, #16
	str	w8, [sp, #2736]
LBB2_368:
	ldr	w8, [sp, #2736]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_370
; %bb.369:
	ldr	w8, [sp, #2732]
	add	w8, w8, #8
	str	w8, [sp, #2732]
	ldr	w8, [sp, #2736]
	lsl	w8, w8, #8
	str	w8, [sp, #2736]
LBB2_370:                               ; %countLeadingZeros32.exit73
	ldr	w8, [sp, #2736]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #2732]
	add	w8, w9, w8
	str	w8, [sp, #2732]
	ldr	w8, [sp, #2732]
	sub	w8, w8, #1
	str	w8, [sp, #2624]
	ldr	w8, [sp, #2636]
	ldr	w9, [sp, #2632]
	ldr	w10, [sp, #2624]
	sub	w9, w9, w10
	ldr	w10, [sp, #2628]
	ldr	w11, [sp, #2624]
	lsl	w10, w10, w11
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
	cbnz	w8, LBB2_382
; %bb.371:
	ldr	w8, [sp, #2656]
	cmp	w8, #1
	b.ne	LBB2_373
; %bb.372:
	str	wzr, [sp, #2648]
	b	LBB2_381
LBB2_373:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #2648]
	ldr	w8, [sp, #2668]
	cbz	w8, LBB2_377
; %bb.374:
	ldr	w8, [sp, #2656]
	cmp	w8, #3
	b.ne	LBB2_376
; %bb.375:
	str	wzr, [sp, #2648]
LBB2_376:
	b	LBB2_380
LBB2_377:
	ldr	w8, [sp, #2656]
	cmp	w8, #2
	b.ne	LBB2_379
; %bb.378:
	str	wzr, [sp, #2648]
LBB2_379:
	b	LBB2_380
LBB2_380:
	b	LBB2_381
LBB2_381:
	b	LBB2_382
LBB2_382:
	ldr	w8, [sp, #2660]
	and	w8, w8, #0x7f
	str	w8, [sp, #2644]
	ldr	w8, [sp, #2664]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB2_402
; %bb.383:
	ldr	w8, [sp, #2664]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB2_386
; %bb.384:
	ldr	w8, [sp, #2664]
	cmp	w8, #253
	b.ne	LBB2_387
; %bb.385:
	ldr	w8, [sp, #2660]
	ldr	w9, [sp, #2648]
	add	w8, w8, w9
	tbz	w8, #31, LBB2_387
LBB2_386:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #2728]
	ldr	w8, [sp, #2728]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #2668]
	str	w8, [sp, #2724]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2720]
	str	wzr, [sp, #2716]
	ldr	w8, [sp, #2724]
	ldr	w9, [sp, #2720]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2716]
	add	w8, w8, w9
	ldr	w9, [sp, #2648]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #2672]
	b	LBB2_407
LBB2_387:
	ldr	w8, [sp, #2664]
	tbz	w8, #31, LBB2_401
; %bb.388:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB2_391
; %bb.389:
	ldr	w9, [sp, #2664]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB2_391
; %bb.390:
	ldr	w8, [sp, #2660]
	ldr	w9, [sp, #2648]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB2_391:
	and	w8, w8, #0x1
	str	w8, [sp, #2640]
	ldr	w8, [sp, #2660]
	ldr	w9, [sp, #2664]
	neg	w9, w9
	str	w8, [sp, #2712]
	str	w9, [sp, #2708]
	add	x8, sp, #2660
	str	x8, [x19, #2472]
	ldr	w8, [sp, #2708]
	cbnz	w8, LBB2_393
; %bb.392:
	ldr	w8, [sp, #2712]
	str	w8, [sp, #2692]
	b	LBB2_397
LBB2_393:
	ldr	w8, [sp, #2708]
	cmp	w8, #32
	b.ge	LBB2_395
; %bb.394:
	ldr	w8, [sp, #2712]
	ldr	w9, [sp, #2708]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2712]
	ldr	w10, [sp, #2708]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2692]
	b	LBB2_396
LBB2_395:
	ldr	w8, [sp, #2712]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2692]
LBB2_396:
	b	LBB2_397
LBB2_397:                               ; %shift32RightJamming.exit72
	ldr	w8, [sp, #2692]
	ldr	x9, [x19, #2472]
	str	w8, [x9]
	str	wzr, [sp, #2664]
	ldr	w8, [sp, #2660]
	and	w8, w8, #0x7f
	str	w8, [sp, #2644]
	ldr	w8, [sp, #2640]
	cbz	w8, LBB2_400
; %bb.398:
	ldr	w8, [sp, #2644]
	cbz	w8, LBB2_400
; %bb.399:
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
LBB2_400:
	b	LBB2_401
LBB2_401:
	b	LBB2_402
LBB2_402:
	ldr	w8, [sp, #2644]
	cbz	w8, LBB2_404
; %bb.403:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_404:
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
	cbnz	w8, LBB2_406
; %bb.405:
	str	wzr, [sp, #2664]
LBB2_406:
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
LBB2_407:                               ; %roundAndPackFloat32.exit71
	ldr	w8, [sp, #2672]
	str	w8, [sp, #2620]
LBB2_408:                               ; %subFloat32Sigs.exit70
	ldr	w8, [sp, #2620]
	str	w8, [sp, #2216]
	b	LBB2_566
LBB2_409:
	ldr	w8, [sp, #2212]
	ldr	w9, [sp, #2208]
	ldr	w10, [sp, #2204]
	str	w8, [sp, #2256]
	str	w9, [sp, #2252]
	str	w10, [sp, #2248]
	ldr	w8, [sp, #2256]
	str	w8, [sp, #2576]
	ldr	w8, [sp, #2576]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2232]
	ldr	w8, [sp, #2256]
	str	w8, [sp, #2572]
	ldr	w8, [sp, #2572]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2244]
	ldr	w8, [sp, #2252]
	str	w8, [sp, #2568]
	ldr	w8, [sp, #2568]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2228]
	ldr	w8, [sp, #2252]
	str	w8, [sp, #2564]
	ldr	w8, [sp, #2564]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2240]
	ldr	w8, [sp, #2244]
	ldr	w9, [sp, #2240]
	sub	w8, w8, w9
	str	w8, [sp, #2220]
	ldr	w8, [sp, #2232]
	lsl	w8, w8, #6
	str	w8, [sp, #2232]
	ldr	w8, [sp, #2228]
	lsl	w8, w8, #6
	str	w8, [sp, #2228]
	ldr	w8, [sp, #2220]
	cmp	wzr, w8
	b.ge	LBB2_450
; %bb.410:
	ldr	w8, [sp, #2244]
	cmp	w8, #255
	b.ne	LBB2_440
; %bb.411:
	ldr	w8, [sp, #2232]
	cbz	w8, LBB2_439
; %bb.412:
	ldr	w8, [sp, #2256]
	ldr	w9, [sp, #2252]
	str	w8, [sp, #2536]
	str	w9, [sp, #2532]
	ldr	w8, [sp, #2536]
	str	w8, [sp, #2560]
	ldr	w8, [sp, #2560]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2528]
	ldr	w8, [sp, #2536]
	str	w8, [sp, #2556]
	ldr	w8, [sp, #2556]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_414
; %bb.413:
	ldr	w8, [sp, #2556]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_414:                               ; %float32_is_signaling_nan.exit69
	and	w8, w8, #0x1
	str	w8, [sp, #2524]
	ldr	w8, [sp, #2532]
	str	w8, [sp, #2552]
	ldr	w8, [sp, #2552]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2520]
	ldr	w8, [sp, #2532]
	str	w8, [sp, #2548]
	ldr	w8, [sp, #2548]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_416
; %bb.415:
	ldr	w8, [sp, #2548]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_416:                               ; %float32_is_signaling_nan.exit68
	and	w8, w8, #0x1
	str	w8, [sp, #2516]
	ldr	w8, [sp, #2536]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2536]
	ldr	w8, [sp, #2532]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2532]
	ldr	w8, [sp, #2524]
	ldr	w9, [sp, #2516]
	orr	w8, w8, w9
	cbz	w8, LBB2_418
; %bb.417:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2544]
	ldr	w8, [sp, #2544]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_418:
	ldr	w8, [sp, #2524]
	cbz	w8, LBB2_425
; %bb.419:
	ldr	w8, [sp, #2516]
	cbz	w8, LBB2_421
; %bb.420:
	b	LBB2_429
LBB2_421:
	ldr	w8, [sp, #2520]
	cbz	w8, LBB2_423
; %bb.422:
	ldr	w8, [sp, #2532]
	b	LBB2_424
LBB2_423:
	ldr	w8, [sp, #2536]
LBB2_424:
	str	w8, [sp, #2540]
	b	LBB2_438
LBB2_425:
	ldr	w8, [sp, #2528]
	cbz	w8, LBB2_437
; %bb.426:
	ldr	w8, [sp, #2516]
	ldr	w9, [sp, #2520]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_428
; %bb.427:
	ldr	w8, [sp, #2536]
	str	w8, [sp, #2540]
	b	LBB2_438
LBB2_428:
	b	LBB2_429
LBB2_429:
	ldr	w8, [sp, #2536]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2532]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_431
; %bb.430:
	ldr	w8, [sp, #2532]
	str	w8, [sp, #2540]
	b	LBB2_438
LBB2_431:
	ldr	w8, [sp, #2532]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2536]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_433
; %bb.432:
	ldr	w8, [sp, #2536]
	str	w8, [sp, #2540]
	b	LBB2_438
LBB2_433:
	ldr	w8, [sp, #2536]
	ldr	w9, [sp, #2532]
	cmp	w8, w9
	b.hs	LBB2_435
; %bb.434:
	ldr	w8, [sp, #2536]
	b	LBB2_436
LBB2_435:
	ldr	w8, [sp, #2532]
LBB2_436:
	str	w8, [sp, #2540]
	b	LBB2_438
LBB2_437:
	ldr	w8, [sp, #2532]
	str	w8, [sp, #2540]
LBB2_438:                               ; %propagateFloat32NaN.exit67
	ldr	w8, [sp, #2540]
	str	w8, [sp, #2260]
	b	LBB2_565
LBB2_439:
	ldr	w8, [sp, #2256]
	str	w8, [sp, #2260]
	b	LBB2_565
LBB2_440:
	ldr	w8, [sp, #2240]
	cbnz	w8, LBB2_442
; %bb.441:
	ldr	w8, [sp, #2220]
	sub	w8, w8, #1
	str	w8, [sp, #2220]
	b	LBB2_443
LBB2_442:
	ldr	w8, [sp, #2228]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #2228]
LBB2_443:
	ldr	w8, [sp, #2228]
	ldr	w9, [sp, #2220]
	str	w8, [sp, #2512]
	str	w9, [sp, #2508]
	add	x8, sp, #2228
	str	x8, [x19, #2272]
	ldr	w8, [sp, #2508]
	cbnz	w8, LBB2_445
; %bb.444:
	ldr	w8, [sp, #2512]
	str	w8, [sp, #2492]
	b	LBB2_449
LBB2_445:
	ldr	w8, [sp, #2508]
	cmp	w8, #32
	b.ge	LBB2_447
; %bb.446:
	ldr	w8, [sp, #2512]
	ldr	w9, [sp, #2508]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2512]
	ldr	w10, [sp, #2508]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2492]
	b	LBB2_448
LBB2_447:
	ldr	w8, [sp, #2512]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2492]
LBB2_448:
	b	LBB2_449
LBB2_449:                               ; %shift32RightJamming.exit66
	ldr	w8, [sp, #2492]
	ldr	x9, [x19, #2272]
	str	w8, [x9]
	ldr	w8, [sp, #2244]
	str	w8, [sp, #2236]
	b	LBB2_524
LBB2_450:
	ldr	w8, [sp, #2220]
	tbz	w8, #31, LBB2_491
; %bb.451:
	ldr	w8, [sp, #2240]
	cmp	w8, #255
	b.ne	LBB2_481
; %bb.452:
	ldr	w8, [sp, #2228]
	cbz	w8, LBB2_480
; %bb.453:
	ldr	w8, [sp, #2256]
	ldr	w9, [sp, #2252]
	str	w8, [sp, #2464]
	str	w9, [sp, #2460]
	ldr	w8, [sp, #2464]
	str	w8, [sp, #2488]
	ldr	w8, [sp, #2488]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2456]
	ldr	w8, [sp, #2464]
	str	w8, [sp, #2484]
	ldr	w8, [sp, #2484]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_455
; %bb.454:
	ldr	w8, [sp, #2484]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_455:                               ; %float32_is_signaling_nan.exit65
	and	w8, w8, #0x1
	str	w8, [sp, #2452]
	ldr	w8, [sp, #2460]
	str	w8, [sp, #2480]
	ldr	w8, [sp, #2480]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2448]
	ldr	w8, [sp, #2460]
	str	w8, [sp, #2476]
	ldr	w8, [sp, #2476]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_457
; %bb.456:
	ldr	w8, [sp, #2476]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_457:                               ; %float32_is_signaling_nan.exit64
	and	w8, w8, #0x1
	str	w8, [sp, #2444]
	ldr	w8, [sp, #2464]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2464]
	ldr	w8, [sp, #2460]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2460]
	ldr	w8, [sp, #2452]
	ldr	w9, [sp, #2444]
	orr	w8, w8, w9
	cbz	w8, LBB2_459
; %bb.458:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2472]
	ldr	w8, [sp, #2472]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_459:
	ldr	w8, [sp, #2452]
	cbz	w8, LBB2_466
; %bb.460:
	ldr	w8, [sp, #2444]
	cbz	w8, LBB2_462
; %bb.461:
	b	LBB2_470
LBB2_462:
	ldr	w8, [sp, #2448]
	cbz	w8, LBB2_464
; %bb.463:
	ldr	w8, [sp, #2460]
	b	LBB2_465
LBB2_464:
	ldr	w8, [sp, #2464]
LBB2_465:
	str	w8, [sp, #2468]
	b	LBB2_479
LBB2_466:
	ldr	w8, [sp, #2456]
	cbz	w8, LBB2_478
; %bb.467:
	ldr	w8, [sp, #2444]
	ldr	w9, [sp, #2448]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_469
; %bb.468:
	ldr	w8, [sp, #2464]
	str	w8, [sp, #2468]
	b	LBB2_479
LBB2_469:
	b	LBB2_470
LBB2_470:
	ldr	w8, [sp, #2464]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2460]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_472
; %bb.471:
	ldr	w8, [sp, #2460]
	str	w8, [sp, #2468]
	b	LBB2_479
LBB2_472:
	ldr	w8, [sp, #2460]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2464]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_474
; %bb.473:
	ldr	w8, [sp, #2464]
	str	w8, [sp, #2468]
	b	LBB2_479
LBB2_474:
	ldr	w8, [sp, #2464]
	ldr	w9, [sp, #2460]
	cmp	w8, w9
	b.hs	LBB2_476
; %bb.475:
	ldr	w8, [sp, #2464]
	b	LBB2_477
LBB2_476:
	ldr	w8, [sp, #2460]
LBB2_477:
	str	w8, [sp, #2468]
	b	LBB2_479
LBB2_478:
	ldr	w8, [sp, #2460]
	str	w8, [sp, #2468]
LBB2_479:                               ; %propagateFloat32NaN.exit63
	ldr	w8, [sp, #2468]
	str	w8, [sp, #2260]
	b	LBB2_565
LBB2_480:
	ldr	w8, [sp, #2248]
	str	w8, [sp, #2440]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2436]
	str	wzr, [sp, #2432]
	ldr	w8, [sp, #2440]
	ldr	w9, [sp, #2436]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2432]
	add	w8, w8, w9
	str	w8, [sp, #2260]
	b	LBB2_565
LBB2_481:
	ldr	w8, [sp, #2244]
	cbnz	w8, LBB2_483
; %bb.482:
	ldr	w8, [sp, #2220]
	add	w8, w8, #1
	str	w8, [sp, #2220]
	b	LBB2_484
LBB2_483:
	ldr	w8, [sp, #2232]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #2232]
LBB2_484:
	ldr	w8, [sp, #2232]
	ldr	w9, [sp, #2220]
	neg	w9, w9
	str	w8, [sp, #2428]
	str	w9, [sp, #2424]
	add	x8, sp, #2232
	str	x8, [x19, #2192]
	ldr	w8, [sp, #2424]
	cbnz	w8, LBB2_486
; %bb.485:
	ldr	w8, [sp, #2428]
	str	w8, [sp, #2412]
	b	LBB2_490
LBB2_486:
	ldr	w8, [sp, #2424]
	cmp	w8, #32
	b.ge	LBB2_488
; %bb.487:
	ldr	w8, [sp, #2428]
	ldr	w9, [sp, #2424]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2428]
	ldr	w10, [sp, #2424]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2412]
	b	LBB2_489
LBB2_488:
	ldr	w8, [sp, #2428]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2412]
LBB2_489:
	b	LBB2_490
LBB2_490:                               ; %shift32RightJamming.exit62
	ldr	w8, [sp, #2412]
	ldr	x9, [x19, #2192]
	str	w8, [x9]
	ldr	w8, [sp, #2240]
	str	w8, [sp, #2236]
	b	LBB2_524
LBB2_491:
	ldr	w8, [sp, #2244]
	cmp	w8, #255
	b.ne	LBB2_521
; %bb.492:
	ldr	w8, [sp, #2232]
	ldr	w9, [sp, #2228]
	orr	w8, w8, w9
	cbz	w8, LBB2_520
; %bb.493:
	ldr	w8, [sp, #2256]
	ldr	w9, [sp, #2252]
	str	w8, [sp, #2384]
	str	w9, [sp, #2380]
	ldr	w8, [sp, #2384]
	str	w8, [sp, #2408]
	ldr	w8, [sp, #2408]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2376]
	ldr	w8, [sp, #2384]
	str	w8, [sp, #2404]
	ldr	w8, [sp, #2404]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_495
; %bb.494:
	ldr	w8, [sp, #2404]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_495:                               ; %float32_is_signaling_nan.exit61
	and	w8, w8, #0x1
	str	w8, [sp, #2372]
	ldr	w8, [sp, #2380]
	str	w8, [sp, #2400]
	ldr	w8, [sp, #2400]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2368]
	ldr	w8, [sp, #2380]
	str	w8, [sp, #2396]
	ldr	w8, [sp, #2396]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_497
; %bb.496:
	ldr	w8, [sp, #2396]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_497:                               ; %float32_is_signaling_nan.exit60
	and	w8, w8, #0x1
	str	w8, [sp, #2364]
	ldr	w8, [sp, #2384]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2384]
	ldr	w8, [sp, #2380]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2380]
	ldr	w8, [sp, #2372]
	ldr	w9, [sp, #2364]
	orr	w8, w8, w9
	cbz	w8, LBB2_499
; %bb.498:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2392]
	ldr	w8, [sp, #2392]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_499:
	ldr	w8, [sp, #2372]
	cbz	w8, LBB2_506
; %bb.500:
	ldr	w8, [sp, #2364]
	cbz	w8, LBB2_502
; %bb.501:
	b	LBB2_510
LBB2_502:
	ldr	w8, [sp, #2368]
	cbz	w8, LBB2_504
; %bb.503:
	ldr	w8, [sp, #2380]
	b	LBB2_505
LBB2_504:
	ldr	w8, [sp, #2384]
LBB2_505:
	str	w8, [sp, #2388]
	b	LBB2_519
LBB2_506:
	ldr	w8, [sp, #2376]
	cbz	w8, LBB2_518
; %bb.507:
	ldr	w8, [sp, #2364]
	ldr	w9, [sp, #2368]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_509
; %bb.508:
	ldr	w8, [sp, #2384]
	str	w8, [sp, #2388]
	b	LBB2_519
LBB2_509:
	b	LBB2_510
LBB2_510:
	ldr	w8, [sp, #2384]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2380]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_512
; %bb.511:
	ldr	w8, [sp, #2380]
	str	w8, [sp, #2388]
	b	LBB2_519
LBB2_512:
	ldr	w8, [sp, #2380]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2384]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_514
; %bb.513:
	ldr	w8, [sp, #2384]
	str	w8, [sp, #2388]
	b	LBB2_519
LBB2_514:
	ldr	w8, [sp, #2384]
	ldr	w9, [sp, #2380]
	cmp	w8, w9
	b.hs	LBB2_516
; %bb.515:
	ldr	w8, [sp, #2384]
	b	LBB2_517
LBB2_516:
	ldr	w8, [sp, #2380]
LBB2_517:
	str	w8, [sp, #2388]
	b	LBB2_519
LBB2_518:
	ldr	w8, [sp, #2380]
	str	w8, [sp, #2388]
LBB2_519:                               ; %propagateFloat32NaN.exit59
	ldr	w8, [sp, #2388]
	str	w8, [sp, #2260]
	b	LBB2_565
LBB2_520:
	ldr	w8, [sp, #2256]
	str	w8, [sp, #2260]
	b	LBB2_565
LBB2_521:
	ldr	w8, [sp, #2244]
	cbnz	w8, LBB2_523
; %bb.522:
	ldr	w8, [sp, #2248]
	ldr	w9, [sp, #2232]
	ldr	w10, [sp, #2228]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #2360]
	str	wzr, [sp, #2356]
	str	w9, [sp, #2352]
	ldr	w8, [sp, #2360]
	ldr	w9, [sp, #2356]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2352]
	add	w8, w8, w9
	str	w8, [sp, #2260]
	b	LBB2_565
LBB2_523:
	ldr	w8, [sp, #2232]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #2228]
	add	w8, w8, w9
	str	w8, [sp, #2224]
	ldr	w8, [sp, #2244]
	str	w8, [sp, #2236]
	b	LBB2_527
LBB2_524:
	ldr	w8, [sp, #2232]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #2232]
	ldr	w8, [sp, #2232]
	ldr	w9, [sp, #2228]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #2224]
	ldr	w8, [sp, #2236]
	sub	w8, w8, #1
	str	w8, [sp, #2236]
	ldr	w8, [sp, #2224]
	tbz	w8, #31, LBB2_526
; %bb.525:
	ldr	w8, [sp, #2232]
	ldr	w9, [sp, #2228]
	add	w8, w8, w9
	str	w8, [sp, #2224]
	ldr	w8, [sp, #2236]
	add	w8, w8, #1
	str	w8, [sp, #2236]
LBB2_526:
	b	LBB2_527
LBB2_527:
	ldr	w8, [sp, #2248]
	ldr	w9, [sp, #2236]
	ldr	w10, [sp, #2224]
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
	cbnz	w8, LBB2_539
; %bb.528:
	ldr	w8, [sp, #2280]
	cmp	w8, #1
	b.ne	LBB2_530
; %bb.529:
	str	wzr, [sp, #2272]
	b	LBB2_538
LBB2_530:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #2272]
	ldr	w8, [sp, #2292]
	cbz	w8, LBB2_534
; %bb.531:
	ldr	w8, [sp, #2280]
	cmp	w8, #3
	b.ne	LBB2_533
; %bb.532:
	str	wzr, [sp, #2272]
LBB2_533:
	b	LBB2_537
LBB2_534:
	ldr	w8, [sp, #2280]
	cmp	w8, #2
	b.ne	LBB2_536
; %bb.535:
	str	wzr, [sp, #2272]
LBB2_536:
	b	LBB2_537
LBB2_537:
	b	LBB2_538
LBB2_538:
	b	LBB2_539
LBB2_539:
	ldr	w8, [sp, #2284]
	and	w8, w8, #0x7f
	str	w8, [sp, #2268]
	ldr	w8, [sp, #2288]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB2_559
; %bb.540:
	ldr	w8, [sp, #2288]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB2_543
; %bb.541:
	ldr	w8, [sp, #2288]
	cmp	w8, #253
	b.ne	LBB2_544
; %bb.542:
	ldr	w8, [sp, #2284]
	ldr	w9, [sp, #2272]
	add	w8, w8, w9
	tbz	w8, #31, LBB2_544
LBB2_543:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #2348]
	ldr	w8, [sp, #2348]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #2292]
	str	w8, [sp, #2344]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2340]
	str	wzr, [sp, #2336]
	ldr	w8, [sp, #2344]
	ldr	w9, [sp, #2340]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2336]
	add	w8, w8, w9
	ldr	w9, [sp, #2272]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #2296]
	b	LBB2_564
LBB2_544:
	ldr	w8, [sp, #2288]
	tbz	w8, #31, LBB2_558
; %bb.545:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB2_548
; %bb.546:
	ldr	w9, [sp, #2288]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB2_548
; %bb.547:
	ldr	w8, [sp, #2284]
	ldr	w9, [sp, #2272]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB2_548:
	and	w8, w8, #0x1
	str	w8, [sp, #2264]
	ldr	w8, [sp, #2284]
	ldr	w9, [sp, #2288]
	neg	w9, w9
	str	w8, [sp, #2332]
	str	w9, [sp, #2328]
	add	x8, sp, #2284
	str	x8, [x19, #2096]
	ldr	w8, [sp, #2328]
	cbnz	w8, LBB2_550
; %bb.549:
	ldr	w8, [sp, #2332]
	str	w8, [sp, #2316]
	b	LBB2_554
LBB2_550:
	ldr	w8, [sp, #2328]
	cmp	w8, #32
	b.ge	LBB2_552
; %bb.551:
	ldr	w8, [sp, #2332]
	ldr	w9, [sp, #2328]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2332]
	ldr	w10, [sp, #2328]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2316]
	b	LBB2_553
LBB2_552:
	ldr	w8, [sp, #2332]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2316]
LBB2_553:
	b	LBB2_554
LBB2_554:                               ; %shift32RightJamming.exit58
	ldr	w8, [sp, #2316]
	ldr	x9, [x19, #2096]
	str	w8, [x9]
	str	wzr, [sp, #2288]
	ldr	w8, [sp, #2284]
	and	w8, w8, #0x7f
	str	w8, [sp, #2268]
	ldr	w8, [sp, #2264]
	cbz	w8, LBB2_557
; %bb.555:
	ldr	w8, [sp, #2268]
	cbz	w8, LBB2_557
; %bb.556:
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
LBB2_557:
	b	LBB2_558
LBB2_558:
	b	LBB2_559
LBB2_559:
	ldr	w8, [sp, #2268]
	cbz	w8, LBB2_561
; %bb.560:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_561:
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
	cbnz	w8, LBB2_563
; %bb.562:
	str	wzr, [sp, #2288]
LBB2_563:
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
LBB2_564:                               ; %roundAndPackFloat32.exit57
	ldr	w8, [sp, #2296]
	str	w8, [sp, #2260]
LBB2_565:                               ; %addFloat32Sigs.exit56
	ldr	w8, [sp, #2260]
	str	w8, [sp, #2216]
LBB2_566:                               ; %float32_sub.exit55
	ldr	w8, [sp, #2216]
	fmov	s0, w8
	str	s0, [sp, #8]
	ldr	s0, [sp, #12]
	ldr	s1, [sp, #12]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #1808]
	str	w9, [sp, #1804]
	ldr	w8, [sp, #1808]
	str	w8, [sp, #2196]
	ldr	w8, [sp, #2196]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1776]
	ldr	w8, [sp, #1808]
	str	w8, [sp, #2192]
	ldr	w8, [sp, #2192]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1788]
	ldr	w8, [sp, #1808]
	str	w8, [sp, #2188]
	ldr	w8, [sp, #2188]
	lsr	w8, w8, #31
	str	w8, [sp, #1800]
	ldr	w8, [sp, #1804]
	str	w8, [sp, #2184]
	ldr	w8, [sp, #2184]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1772]
	ldr	w8, [sp, #1804]
	str	w8, [sp, #2180]
	ldr	w8, [sp, #2180]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1784]
	ldr	w8, [sp, #1804]
	str	w8, [sp, #2176]
	ldr	w8, [sp, #2176]
	lsr	w8, w8, #31
	str	w8, [sp, #1796]
	ldr	w8, [sp, #1800]
	ldr	w9, [sp, #1796]
	eor	w8, w8, w9
	str	w8, [sp, #1792]
	ldr	w8, [sp, #1788]
	cmp	w8, #255
	b.ne	LBB2_600
; %bb.567:
	ldr	w8, [sp, #1776]
	cbnz	w8, LBB2_570
; %bb.568:
	ldr	w8, [sp, #1784]
	cmp	w8, #255
	b.ne	LBB2_597
; %bb.569:
	ldr	w8, [sp, #1772]
	cbz	w8, LBB2_597
LBB2_570:
	ldr	w8, [sp, #1808]
	ldr	w9, [sp, #1804]
	str	w8, [sp, #2148]
	str	w9, [sp, #2144]
	ldr	w8, [sp, #2148]
	str	w8, [sp, #2172]
	ldr	w8, [sp, #2172]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2140]
	ldr	w8, [sp, #2148]
	str	w8, [sp, #2168]
	ldr	w8, [sp, #2168]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_572
; %bb.571:
	ldr	w8, [sp, #2168]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_572:                               ; %float32_is_signaling_nan.exit54
	and	w8, w8, #0x1
	str	w8, [sp, #2136]
	ldr	w8, [sp, #2144]
	str	w8, [sp, #2164]
	ldr	w8, [sp, #2164]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2132]
	ldr	w8, [sp, #2144]
	str	w8, [sp, #2160]
	ldr	w8, [sp, #2160]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_574
; %bb.573:
	ldr	w8, [sp, #2160]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_574:                               ; %float32_is_signaling_nan.exit53
	and	w8, w8, #0x1
	str	w8, [sp, #2128]
	ldr	w8, [sp, #2148]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2148]
	ldr	w8, [sp, #2144]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2144]
	ldr	w8, [sp, #2136]
	ldr	w9, [sp, #2128]
	orr	w8, w8, w9
	cbz	w8, LBB2_576
; %bb.575:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2156]
	ldr	w8, [sp, #2156]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_576:
	ldr	w8, [sp, #2136]
	cbz	w8, LBB2_583
; %bb.577:
	ldr	w8, [sp, #2128]
	cbz	w8, LBB2_579
; %bb.578:
	b	LBB2_587
LBB2_579:
	ldr	w8, [sp, #2132]
	cbz	w8, LBB2_581
; %bb.580:
	ldr	w8, [sp, #2144]
	b	LBB2_582
LBB2_581:
	ldr	w8, [sp, #2148]
LBB2_582:
	str	w8, [sp, #2152]
	b	LBB2_596
LBB2_583:
	ldr	w8, [sp, #2140]
	cbz	w8, LBB2_595
; %bb.584:
	ldr	w8, [sp, #2128]
	ldr	w9, [sp, #2132]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_586
; %bb.585:
	ldr	w8, [sp, #2148]
	str	w8, [sp, #2152]
	b	LBB2_596
LBB2_586:
	b	LBB2_587
LBB2_587:
	ldr	w8, [sp, #2148]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2144]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_589
; %bb.588:
	ldr	w8, [sp, #2144]
	str	w8, [sp, #2152]
	b	LBB2_596
LBB2_589:
	ldr	w8, [sp, #2144]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2148]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_591
; %bb.590:
	ldr	w8, [sp, #2148]
	str	w8, [sp, #2152]
	b	LBB2_596
LBB2_591:
	ldr	w8, [sp, #2148]
	ldr	w9, [sp, #2144]
	cmp	w8, w9
	b.hs	LBB2_593
; %bb.592:
	ldr	w8, [sp, #2148]
	b	LBB2_594
LBB2_593:
	ldr	w8, [sp, #2144]
LBB2_594:
	str	w8, [sp, #2152]
	b	LBB2_596
LBB2_595:
	ldr	w8, [sp, #2144]
	str	w8, [sp, #2152]
LBB2_596:                               ; %propagateFloat32NaN.exit52
	ldr	w8, [sp, #2152]
	str	w8, [sp, #1812]
	b	LBB2_688
LBB2_597:
	ldr	w8, [sp, #1784]
	ldr	w9, [sp, #1772]
	orr	w8, w8, w9
	cbnz	w8, LBB2_599
; %bb.598:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2124]
	ldr	w8, [sp, #2124]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #1812]
	b	LBB2_688
LBB2_599:
	ldr	w8, [sp, #1792]
	str	w8, [sp, #2120]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2116]
	str	wzr, [sp, #2112]
	ldr	w8, [sp, #2120]
	ldr	w9, [sp, #2116]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2112]
	add	w8, w8, w9
	str	w8, [sp, #1812]
	b	LBB2_688
LBB2_600:
	ldr	w8, [sp, #1784]
	cmp	w8, #255
	b.ne	LBB2_632
; %bb.601:
	ldr	w8, [sp, #1772]
	cbz	w8, LBB2_629
; %bb.602:
	ldr	w8, [sp, #1808]
	ldr	w9, [sp, #1804]
	str	w8, [sp, #2084]
	str	w9, [sp, #2080]
	ldr	w8, [sp, #2084]
	str	w8, [sp, #2108]
	ldr	w8, [sp, #2108]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2076]
	ldr	w8, [sp, #2084]
	str	w8, [sp, #2104]
	ldr	w8, [sp, #2104]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_604
; %bb.603:
	ldr	w8, [sp, #2104]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_604:                               ; %float32_is_signaling_nan.exit51
	and	w8, w8, #0x1
	str	w8, [sp, #2072]
	ldr	w8, [sp, #2080]
	str	w8, [sp, #2100]
	ldr	w8, [sp, #2100]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2068]
	ldr	w8, [sp, #2080]
	str	w8, [sp, #2096]
	ldr	w8, [sp, #2096]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_606
; %bb.605:
	ldr	w8, [sp, #2096]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_606:                               ; %float32_is_signaling_nan.exit50
	and	w8, w8, #0x1
	str	w8, [sp, #2064]
	ldr	w8, [sp, #2084]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2084]
	ldr	w8, [sp, #2080]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2080]
	ldr	w8, [sp, #2072]
	ldr	w9, [sp, #2064]
	orr	w8, w8, w9
	cbz	w8, LBB2_608
; %bb.607:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2092]
	ldr	w8, [sp, #2092]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_608:
	ldr	w8, [sp, #2072]
	cbz	w8, LBB2_615
; %bb.609:
	ldr	w8, [sp, #2064]
	cbz	w8, LBB2_611
; %bb.610:
	b	LBB2_619
LBB2_611:
	ldr	w8, [sp, #2068]
	cbz	w8, LBB2_613
; %bb.612:
	ldr	w8, [sp, #2080]
	b	LBB2_614
LBB2_613:
	ldr	w8, [sp, #2084]
LBB2_614:
	str	w8, [sp, #2088]
	b	LBB2_628
LBB2_615:
	ldr	w8, [sp, #2076]
	cbz	w8, LBB2_627
; %bb.616:
	ldr	w8, [sp, #2064]
	ldr	w9, [sp, #2068]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_618
; %bb.617:
	ldr	w8, [sp, #2084]
	str	w8, [sp, #2088]
	b	LBB2_628
LBB2_618:
	b	LBB2_619
LBB2_619:
	ldr	w8, [sp, #2084]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2080]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_621
; %bb.620:
	ldr	w8, [sp, #2080]
	str	w8, [sp, #2088]
	b	LBB2_628
LBB2_621:
	ldr	w8, [sp, #2080]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2084]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_623
; %bb.622:
	ldr	w8, [sp, #2084]
	str	w8, [sp, #2088]
	b	LBB2_628
LBB2_623:
	ldr	w8, [sp, #2084]
	ldr	w9, [sp, #2080]
	cmp	w8, w9
	b.hs	LBB2_625
; %bb.624:
	ldr	w8, [sp, #2084]
	b	LBB2_626
LBB2_625:
	ldr	w8, [sp, #2080]
LBB2_626:
	str	w8, [sp, #2088]
	b	LBB2_628
LBB2_627:
	ldr	w8, [sp, #2080]
	str	w8, [sp, #2088]
LBB2_628:                               ; %propagateFloat32NaN.exit49
	ldr	w8, [sp, #2088]
	str	w8, [sp, #1812]
	b	LBB2_688
LBB2_629:
	ldr	w8, [sp, #1788]
	ldr	w9, [sp, #1776]
	orr	w8, w8, w9
	cbnz	w8, LBB2_631
; %bb.630:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2060]
	ldr	w8, [sp, #2060]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #1812]
	b	LBB2_688
LBB2_631:
	ldr	w8, [sp, #1792]
	str	w8, [sp, #2056]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2052]
	str	wzr, [sp, #2048]
	ldr	w8, [sp, #2056]
	ldr	w9, [sp, #2052]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2048]
	add	w8, w8, w9
	str	w8, [sp, #1812]
	b	LBB2_688
LBB2_632:
	ldr	w8, [sp, #1788]
	cbnz	w8, LBB2_640
; %bb.633:
	ldr	w8, [sp, #1776]
	cbnz	w8, LBB2_635
; %bb.634:
	ldr	w8, [sp, #1792]
	str	w8, [sp, #2044]
	str	wzr, [sp, #2040]
	str	wzr, [sp, #2036]
	ldr	w8, [sp, #2044]
	ldr	w9, [sp, #2040]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2036]
	add	w8, w8, w9
	str	w8, [sp, #1812]
	b	LBB2_688
LBB2_635:
	ldr	w8, [sp, #1776]
	str	w8, [sp, #2024]
	add	x8, sp, #1788
	str	x8, [x19, #1792]
	add	x8, sp, #1776
	str	x8, [x19, #1784]
	ldr	w8, [sp, #2024]
	str	w8, [sp, #2032]
	str	wzr, [sp, #2028]
	ldr	w8, [sp, #2032]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_637
; %bb.636:
	ldr	w8, [sp, #2028]
	add	w8, w8, #16
	str	w8, [sp, #2028]
	ldr	w8, [sp, #2032]
	lsl	w8, w8, #16
	str	w8, [sp, #2032]
LBB2_637:
	ldr	w8, [sp, #2032]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_639
; %bb.638:
	ldr	w8, [sp, #2028]
	add	w8, w8, #8
	str	w8, [sp, #2028]
	ldr	w8, [sp, #2032]
	lsl	w8, w8, #8
	str	w8, [sp, #2032]
LBB2_639:                               ; %countLeadingZeros32.exit48
	ldr	w8, [sp, #2032]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #2028]
	add	w8, w9, w8
	str	w8, [sp, #2028]
	ldr	w8, [sp, #2028]
	sub	w8, w8, #8
	str	w8, [sp, #2004]
	ldr	w8, [sp, #2024]
	ldr	w9, [sp, #2004]
	lsl	w8, w8, w9
	ldr	x9, [x19, #1784]
	str	w8, [x9]
	ldr	w8, [sp, #2004]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #1792]
	str	w8, [x9]
LBB2_640:
	ldr	w8, [sp, #1784]
	cbnz	w8, LBB2_648
; %bb.641:
	ldr	w8, [sp, #1772]
	cbnz	w8, LBB2_643
; %bb.642:
	ldr	w8, [sp, #1792]
	str	w8, [sp, #2000]
	str	wzr, [sp, #1996]
	str	wzr, [sp, #1992]
	ldr	w8, [sp, #2000]
	ldr	w9, [sp, #1996]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1992]
	add	w8, w8, w9
	str	w8, [sp, #1812]
	b	LBB2_688
LBB2_643:
	ldr	w8, [sp, #1772]
	str	w8, [sp, #1980]
	add	x8, sp, #1784
	str	x8, [x19, #1744]
	add	x8, sp, #1772
	str	x8, [x19, #1736]
	ldr	w8, [sp, #1980]
	str	w8, [sp, #1988]
	str	wzr, [sp, #1984]
	ldr	w8, [sp, #1988]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_645
; %bb.644:
	ldr	w8, [sp, #1984]
	add	w8, w8, #16
	str	w8, [sp, #1984]
	ldr	w8, [sp, #1988]
	lsl	w8, w8, #16
	str	w8, [sp, #1988]
LBB2_645:
	ldr	w8, [sp, #1988]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_647
; %bb.646:
	ldr	w8, [sp, #1984]
	add	w8, w8, #8
	str	w8, [sp, #1984]
	ldr	w8, [sp, #1988]
	lsl	w8, w8, #8
	str	w8, [sp, #1988]
LBB2_647:                               ; %countLeadingZeros32.exit47
	ldr	w8, [sp, #1988]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1984]
	add	w8, w9, w8
	str	w8, [sp, #1984]
	ldr	w8, [sp, #1984]
	sub	w8, w8, #8
	str	w8, [sp, #1956]
	ldr	w8, [sp, #1980]
	ldr	w9, [sp, #1956]
	lsl	w8, w8, w9
	ldr	x9, [x19, #1736]
	str	w8, [x9]
	ldr	w8, [sp, #1956]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #1744]
	str	w8, [x9]
LBB2_648:
	ldr	w8, [sp, #1788]
	ldr	w9, [sp, #1784]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #1780]
	ldr	w8, [sp, #1776]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #1776]
	ldr	w8, [sp, #1772]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #1772]
	ldr	w8, [sp, #1776]
	ldr	w9, [sp, #1772]
	str	w8, [sp, #1952]
	str	w9, [sp, #1948]
	add	x8, sp, #1768
	str	x8, [x19, #1712]
	add	x8, sp, #1764
	str	x8, [x19, #1704]
	ldr	w8, [sp, #1952]
	strh	w8, [sp, #1924]
	ldr	w8, [sp, #1952]
	lsr	w8, w8, #16
	strh	w8, [sp, #1926]
	ldr	w8, [sp, #1948]
	strh	w8, [sp, #1920]
	ldr	w8, [sp, #1948]
	lsr	w8, w8, #16
	strh	w8, [sp, #1922]
	ldrh	w8, [sp, #1924]
	ldrh	w9, [sp, #1920]
	mul	w8, w8, w9
	str	w8, [sp, #1904]
	ldrh	w8, [sp, #1924]
	ldrh	w9, [sp, #1922]
	mul	w8, w8, w9
	str	w8, [sp, #1912]
	ldrh	w8, [sp, #1926]
	ldrh	w9, [sp, #1920]
	mul	w8, w8, w9
	str	w8, [sp, #1908]
	ldrh	w8, [sp, #1926]
	ldrh	w9, [sp, #1922]
	mul	w8, w8, w9
	str	w8, [sp, #1916]
	ldr	w8, [sp, #1908]
	ldr	w9, [sp, #1912]
	add	w8, w9, w8
	str	w8, [sp, #1912]
	ldr	w8, [sp, #1912]
	ldr	w9, [sp, #1908]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #1912]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #1916]
	add	w8, w9, w8
	str	w8, [sp, #1916]
	ldr	w8, [sp, #1912]
	lsl	w8, w8, #16
	str	w8, [sp, #1912]
	ldr	w8, [sp, #1912]
	ldr	w9, [sp, #1904]
	add	w8, w9, w8
	str	w8, [sp, #1904]
	ldr	w8, [sp, #1904]
	ldr	w9, [sp, #1912]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #1916]
	add	w8, w9, w8
	str	w8, [sp, #1916]
	ldr	w8, [sp, #1904]
	ldr	x9, [x19, #1704]
	str	w8, [x9]
	ldr	w8, [sp, #1916]
	ldr	x9, [x19, #1712]
	str	w8, [x9]
	ldr	w8, [sp, #1764]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #1768]
	orr	w8, w9, w8
	str	w8, [sp, #1768]
	ldr	w8, [sp, #1768]
	cmp	wzr, w8, lsl #1
	b.gt	LBB2_650
; %bb.649:
	ldr	w8, [sp, #1768]
	lsl	w8, w8, #1
	str	w8, [sp, #1768]
	ldr	w8, [sp, #1780]
	sub	w8, w8, #1
	str	w8, [sp, #1780]
LBB2_650:
	ldr	w8, [sp, #1792]
	ldr	w9, [sp, #1780]
	ldr	w10, [sp, #1768]
	str	w8, [sp, #1844]
	str	w9, [sp, #1840]
	str	w10, [sp, #1836]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1832]
	ldr	w8, [sp, #1832]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1828]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1824]
	ldr	w8, [sp, #1828]
	cbnz	w8, LBB2_662
; %bb.651:
	ldr	w8, [sp, #1832]
	cmp	w8, #1
	b.ne	LBB2_653
; %bb.652:
	str	wzr, [sp, #1824]
	b	LBB2_661
LBB2_653:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1824]
	ldr	w8, [sp, #1844]
	cbz	w8, LBB2_657
; %bb.654:
	ldr	w8, [sp, #1832]
	cmp	w8, #3
	b.ne	LBB2_656
; %bb.655:
	str	wzr, [sp, #1824]
LBB2_656:
	b	LBB2_660
LBB2_657:
	ldr	w8, [sp, #1832]
	cmp	w8, #2
	b.ne	LBB2_659
; %bb.658:
	str	wzr, [sp, #1824]
LBB2_659:
	b	LBB2_660
LBB2_660:
	b	LBB2_661
LBB2_661:
	b	LBB2_662
LBB2_662:
	ldr	w8, [sp, #1836]
	and	w8, w8, #0x7f
	str	w8, [sp, #1820]
	ldr	w8, [sp, #1840]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB2_682
; %bb.663:
	ldr	w8, [sp, #1840]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB2_666
; %bb.664:
	ldr	w8, [sp, #1840]
	cmp	w8, #253
	b.ne	LBB2_667
; %bb.665:
	ldr	w8, [sp, #1836]
	ldr	w9, [sp, #1824]
	add	w8, w8, w9
	tbz	w8, #31, LBB2_667
LBB2_666:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1900]
	ldr	w8, [sp, #1900]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1844]
	str	w8, [sp, #1896]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1892]
	str	wzr, [sp, #1888]
	ldr	w8, [sp, #1896]
	ldr	w9, [sp, #1892]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1888]
	add	w8, w8, w9
	ldr	w9, [sp, #1824]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1848]
	b	LBB2_687
LBB2_667:
	ldr	w8, [sp, #1840]
	tbz	w8, #31, LBB2_681
; %bb.668:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB2_671
; %bb.669:
	ldr	w9, [sp, #1840]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB2_671
; %bb.670:
	ldr	w8, [sp, #1836]
	ldr	w9, [sp, #1824]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB2_671:
	and	w8, w8, #0x1
	str	w8, [sp, #1816]
	ldr	w8, [sp, #1836]
	ldr	w9, [sp, #1840]
	neg	w9, w9
	str	w8, [sp, #1884]
	str	w9, [sp, #1880]
	add	x8, sp, #1836
	str	x8, [x19, #1648]
	ldr	w8, [sp, #1880]
	cbnz	w8, LBB2_673
; %bb.672:
	ldr	w8, [sp, #1884]
	str	w8, [sp, #1868]
	b	LBB2_677
LBB2_673:
	ldr	w8, [sp, #1880]
	cmp	w8, #32
	b.ge	LBB2_675
; %bb.674:
	ldr	w8, [sp, #1884]
	ldr	w9, [sp, #1880]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1884]
	ldr	w10, [sp, #1880]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1868]
	b	LBB2_676
LBB2_675:
	ldr	w8, [sp, #1884]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1868]
LBB2_676:
	b	LBB2_677
LBB2_677:                               ; %shift32RightJamming.exit46
	ldr	w8, [sp, #1868]
	ldr	x9, [x19, #1648]
	str	w8, [x9]
	str	wzr, [sp, #1840]
	ldr	w8, [sp, #1836]
	and	w8, w8, #0x7f
	str	w8, [sp, #1820]
	ldr	w8, [sp, #1816]
	cbz	w8, LBB2_680
; %bb.678:
	ldr	w8, [sp, #1820]
	cbz	w8, LBB2_680
; %bb.679:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1864]
	ldr	w8, [sp, #1864]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_680:
	b	LBB2_681
LBB2_681:
	b	LBB2_682
LBB2_682:
	ldr	w8, [sp, #1820]
	cbz	w8, LBB2_684
; %bb.683:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_684:
	ldr	w8, [sp, #1836]
	ldr	w9, [sp, #1824]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1836]
	ldr	w8, [sp, #1820]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1828]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1836]
	and	w8, w9, w8
	str	w8, [sp, #1836]
	ldr	w8, [sp, #1836]
	cbnz	w8, LBB2_686
; %bb.685:
	str	wzr, [sp, #1840]
LBB2_686:
	ldr	w8, [sp, #1844]
	ldr	w9, [sp, #1840]
	ldr	w10, [sp, #1836]
	str	w8, [sp, #1860]
	str	w9, [sp, #1856]
	str	w10, [sp, #1852]
	ldr	w8, [sp, #1860]
	ldr	w9, [sp, #1856]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1852]
	add	w8, w8, w9
	str	w8, [sp, #1848]
LBB2_687:                               ; %roundAndPackFloat32.exit45
	ldr	w8, [sp, #1848]
	str	w8, [sp, #1812]
LBB2_688:                               ; %float32_mul.exit44
	ldr	w8, [sp, #1812]
	fmov	s0, w8
	ldr	s1, [sp, #28]
	fmov	w8, s1
	mov	w9, #1082130432                 ; =0x40800000
	str	w9, [sp, #1368]
	str	w8, [sp, #1364]
	ldr	w8, [sp, #1368]
	str	w8, [sp, #1760]
	ldr	w8, [sp, #1760]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1336]
	ldr	w8, [sp, #1368]
	str	w8, [sp, #1756]
	ldr	w8, [sp, #1756]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1348]
	ldr	w8, [sp, #1368]
	str	w8, [sp, #1752]
	ldr	w8, [sp, #1752]
	lsr	w8, w8, #31
	str	w8, [sp, #1360]
	ldr	w8, [sp, #1364]
	str	w8, [sp, #1748]
	ldr	w8, [sp, #1748]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1332]
	ldr	w8, [sp, #1364]
	str	w8, [sp, #1744]
	ldr	w8, [sp, #1744]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1344]
	ldr	w8, [sp, #1364]
	str	w8, [sp, #1740]
	ldr	w8, [sp, #1740]
	lsr	w8, w8, #31
	str	w8, [sp, #1356]
	ldr	w8, [sp, #1360]
	ldr	w9, [sp, #1356]
	eor	w8, w8, w9
	str	w8, [sp, #1352]
	ldr	w8, [sp, #1348]
	cmp	w8, #255
	b.ne	LBB2_722
; %bb.689:
	ldr	w8, [sp, #1336]
	cbnz	w8, LBB2_692
; %bb.690:
	ldr	w8, [sp, #1344]
	cmp	w8, #255
	b.ne	LBB2_719
; %bb.691:
	ldr	w8, [sp, #1332]
	cbz	w8, LBB2_719
LBB2_692:
	ldr	w8, [sp, #1368]
	ldr	w9, [sp, #1364]
	str	w8, [sp, #1712]
	str	w9, [sp, #1708]
	ldr	w8, [sp, #1712]
	str	w8, [sp, #1736]
	ldr	w8, [sp, #1736]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1704]
	ldr	w8, [sp, #1712]
	str	w8, [sp, #1732]
	ldr	w8, [sp, #1732]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_694
; %bb.693:
	ldr	w8, [sp, #1732]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_694:                               ; %float32_is_signaling_nan.exit43
	and	w8, w8, #0x1
	str	w8, [sp, #1700]
	ldr	w8, [sp, #1708]
	str	w8, [sp, #1728]
	ldr	w8, [sp, #1728]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1696]
	ldr	w8, [sp, #1708]
	str	w8, [sp, #1724]
	ldr	w8, [sp, #1724]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_696
; %bb.695:
	ldr	w8, [sp, #1724]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_696:                               ; %float32_is_signaling_nan.exit42
	and	w8, w8, #0x1
	str	w8, [sp, #1692]
	ldr	w8, [sp, #1712]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1712]
	ldr	w8, [sp, #1708]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1708]
	ldr	w8, [sp, #1700]
	ldr	w9, [sp, #1692]
	orr	w8, w8, w9
	cbz	w8, LBB2_698
; %bb.697:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1720]
	ldr	w8, [sp, #1720]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_698:
	ldr	w8, [sp, #1700]
	cbz	w8, LBB2_705
; %bb.699:
	ldr	w8, [sp, #1692]
	cbz	w8, LBB2_701
; %bb.700:
	b	LBB2_709
LBB2_701:
	ldr	w8, [sp, #1696]
	cbz	w8, LBB2_703
; %bb.702:
	ldr	w8, [sp, #1708]
	b	LBB2_704
LBB2_703:
	ldr	w8, [sp, #1712]
LBB2_704:
	str	w8, [sp, #1716]
	b	LBB2_718
LBB2_705:
	ldr	w8, [sp, #1704]
	cbz	w8, LBB2_717
; %bb.706:
	ldr	w8, [sp, #1692]
	ldr	w9, [sp, #1696]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_708
; %bb.707:
	ldr	w8, [sp, #1712]
	str	w8, [sp, #1716]
	b	LBB2_718
LBB2_708:
	b	LBB2_709
LBB2_709:
	ldr	w8, [sp, #1712]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1708]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_711
; %bb.710:
	ldr	w8, [sp, #1708]
	str	w8, [sp, #1716]
	b	LBB2_718
LBB2_711:
	ldr	w8, [sp, #1708]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1712]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_713
; %bb.712:
	ldr	w8, [sp, #1712]
	str	w8, [sp, #1716]
	b	LBB2_718
LBB2_713:
	ldr	w8, [sp, #1712]
	ldr	w9, [sp, #1708]
	cmp	w8, w9
	b.hs	LBB2_715
; %bb.714:
	ldr	w8, [sp, #1712]
	b	LBB2_716
LBB2_715:
	ldr	w8, [sp, #1708]
LBB2_716:
	str	w8, [sp, #1716]
	b	LBB2_718
LBB2_717:
	ldr	w8, [sp, #1708]
	str	w8, [sp, #1716]
LBB2_718:                               ; %propagateFloat32NaN.exit41
	ldr	w8, [sp, #1716]
	str	w8, [sp, #1372]
	b	LBB2_810
LBB2_719:
	ldr	w8, [sp, #1344]
	ldr	w9, [sp, #1332]
	orr	w8, w8, w9
	cbnz	w8, LBB2_721
; %bb.720:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1688]
	ldr	w8, [sp, #1688]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #1372]
	b	LBB2_810
LBB2_721:
	ldr	w8, [sp, #1352]
	str	w8, [sp, #1684]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1680]
	str	wzr, [sp, #1676]
	ldr	w8, [sp, #1684]
	ldr	w9, [sp, #1680]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1676]
	add	w8, w8, w9
	str	w8, [sp, #1372]
	b	LBB2_810
LBB2_722:
	ldr	w8, [sp, #1344]
	cmp	w8, #255
	b.ne	LBB2_754
; %bb.723:
	ldr	w8, [sp, #1332]
	cbz	w8, LBB2_751
; %bb.724:
	ldr	w8, [sp, #1368]
	ldr	w9, [sp, #1364]
	str	w8, [sp, #1648]
	str	w9, [sp, #1644]
	ldr	w8, [sp, #1648]
	str	w8, [sp, #1672]
	ldr	w8, [sp, #1672]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1640]
	ldr	w8, [sp, #1648]
	str	w8, [sp, #1668]
	ldr	w8, [sp, #1668]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_726
; %bb.725:
	ldr	w8, [sp, #1668]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_726:                               ; %float32_is_signaling_nan.exit40
	and	w8, w8, #0x1
	str	w8, [sp, #1636]
	ldr	w8, [sp, #1644]
	str	w8, [sp, #1664]
	ldr	w8, [sp, #1664]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1632]
	ldr	w8, [sp, #1644]
	str	w8, [sp, #1660]
	ldr	w8, [sp, #1660]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_728
; %bb.727:
	ldr	w8, [sp, #1660]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_728:                               ; %float32_is_signaling_nan.exit39
	and	w8, w8, #0x1
	str	w8, [sp, #1628]
	ldr	w8, [sp, #1648]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1648]
	ldr	w8, [sp, #1644]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1644]
	ldr	w8, [sp, #1636]
	ldr	w9, [sp, #1628]
	orr	w8, w8, w9
	cbz	w8, LBB2_730
; %bb.729:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1656]
	ldr	w8, [sp, #1656]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_730:
	ldr	w8, [sp, #1636]
	cbz	w8, LBB2_737
; %bb.731:
	ldr	w8, [sp, #1628]
	cbz	w8, LBB2_733
; %bb.732:
	b	LBB2_741
LBB2_733:
	ldr	w8, [sp, #1632]
	cbz	w8, LBB2_735
; %bb.734:
	ldr	w8, [sp, #1644]
	b	LBB2_736
LBB2_735:
	ldr	w8, [sp, #1648]
LBB2_736:
	str	w8, [sp, #1652]
	b	LBB2_750
LBB2_737:
	ldr	w8, [sp, #1640]
	cbz	w8, LBB2_749
; %bb.738:
	ldr	w8, [sp, #1628]
	ldr	w9, [sp, #1632]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_740
; %bb.739:
	ldr	w8, [sp, #1648]
	str	w8, [sp, #1652]
	b	LBB2_750
LBB2_740:
	b	LBB2_741
LBB2_741:
	ldr	w8, [sp, #1648]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1644]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_743
; %bb.742:
	ldr	w8, [sp, #1644]
	str	w8, [sp, #1652]
	b	LBB2_750
LBB2_743:
	ldr	w8, [sp, #1644]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1648]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_745
; %bb.744:
	ldr	w8, [sp, #1648]
	str	w8, [sp, #1652]
	b	LBB2_750
LBB2_745:
	ldr	w8, [sp, #1648]
	ldr	w9, [sp, #1644]
	cmp	w8, w9
	b.hs	LBB2_747
; %bb.746:
	ldr	w8, [sp, #1648]
	b	LBB2_748
LBB2_747:
	ldr	w8, [sp, #1644]
LBB2_748:
	str	w8, [sp, #1652]
	b	LBB2_750
LBB2_749:
	ldr	w8, [sp, #1644]
	str	w8, [sp, #1652]
LBB2_750:                               ; %propagateFloat32NaN.exit38
	ldr	w8, [sp, #1652]
	str	w8, [sp, #1372]
	b	LBB2_810
LBB2_751:
	ldr	w8, [sp, #1348]
	ldr	w9, [sp, #1336]
	orr	w8, w8, w9
	cbnz	w8, LBB2_753
; %bb.752:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1624]
	ldr	w8, [sp, #1624]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #1372]
	b	LBB2_810
LBB2_753:
	ldr	w8, [sp, #1352]
	str	w8, [sp, #1620]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1616]
	str	wzr, [sp, #1612]
	ldr	w8, [sp, #1620]
	ldr	w9, [sp, #1616]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1612]
	add	w8, w8, w9
	str	w8, [sp, #1372]
	b	LBB2_810
LBB2_754:
	ldr	w8, [sp, #1348]
	cbnz	w8, LBB2_762
; %bb.755:
	ldr	w8, [sp, #1336]
	cbnz	w8, LBB2_757
; %bb.756:
	ldr	w8, [sp, #1352]
	str	w8, [sp, #1608]
	str	wzr, [sp, #1604]
	str	wzr, [sp, #1600]
	ldr	w8, [sp, #1608]
	ldr	w9, [sp, #1604]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1600]
	add	w8, w8, w9
	str	w8, [sp, #1372]
	b	LBB2_810
LBB2_757:
	ldr	w8, [sp, #1336]
	str	w8, [sp, #1588]
	add	x8, sp, #1348
	str	x8, [x19, #1352]
	add	x8, sp, #1336
	str	x8, [x19, #1344]
	ldr	w8, [sp, #1588]
	str	w8, [sp, #1596]
	str	wzr, [sp, #1592]
	ldr	w8, [sp, #1596]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_759
; %bb.758:
	ldr	w8, [sp, #1592]
	add	w8, w8, #16
	str	w8, [sp, #1592]
	ldr	w8, [sp, #1596]
	lsl	w8, w8, #16
	str	w8, [sp, #1596]
LBB2_759:
	ldr	w8, [sp, #1596]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_761
; %bb.760:
	ldr	w8, [sp, #1592]
	add	w8, w8, #8
	str	w8, [sp, #1592]
	ldr	w8, [sp, #1596]
	lsl	w8, w8, #8
	str	w8, [sp, #1596]
LBB2_761:                               ; %countLeadingZeros32.exit37
	ldr	w8, [sp, #1596]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1592]
	add	w8, w9, w8
	str	w8, [sp, #1592]
	ldr	w8, [sp, #1592]
	sub	w8, w8, #8
	str	w8, [sp, #1564]
	ldr	w8, [sp, #1588]
	ldr	w9, [sp, #1564]
	lsl	w8, w8, w9
	ldr	x9, [x19, #1344]
	str	w8, [x9]
	ldr	w8, [sp, #1564]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #1352]
	str	w8, [x9]
LBB2_762:
	ldr	w8, [sp, #1344]
	cbnz	w8, LBB2_770
; %bb.763:
	ldr	w8, [sp, #1332]
	cbnz	w8, LBB2_765
; %bb.764:
	ldr	w8, [sp, #1352]
	str	w8, [sp, #1560]
	str	wzr, [sp, #1556]
	str	wzr, [sp, #1552]
	ldr	w8, [sp, #1560]
	ldr	w9, [sp, #1556]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1552]
	add	w8, w8, w9
	str	w8, [sp, #1372]
	b	LBB2_810
LBB2_765:
	ldr	w8, [sp, #1332]
	str	w8, [sp, #1540]
	add	x8, sp, #1344
	str	x8, [x19, #1304]
	add	x8, sp, #1332
	str	x8, [x19, #1296]
	ldr	w8, [sp, #1540]
	str	w8, [sp, #1548]
	str	wzr, [sp, #1544]
	ldr	w8, [sp, #1548]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_767
; %bb.766:
	ldr	w8, [sp, #1544]
	add	w8, w8, #16
	str	w8, [sp, #1544]
	ldr	w8, [sp, #1548]
	lsl	w8, w8, #16
	str	w8, [sp, #1548]
LBB2_767:
	ldr	w8, [sp, #1548]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_769
; %bb.768:
	ldr	w8, [sp, #1544]
	add	w8, w8, #8
	str	w8, [sp, #1544]
	ldr	w8, [sp, #1548]
	lsl	w8, w8, #8
	str	w8, [sp, #1548]
LBB2_769:                               ; %countLeadingZeros32.exit36
	ldr	w8, [sp, #1548]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1544]
	add	w8, w9, w8
	str	w8, [sp, #1544]
	ldr	w8, [sp, #1544]
	sub	w8, w8, #8
	str	w8, [sp, #1516]
	ldr	w8, [sp, #1540]
	ldr	w9, [sp, #1516]
	lsl	w8, w8, w9
	ldr	x9, [x19, #1296]
	str	w8, [x9]
	ldr	w8, [sp, #1516]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #1304]
	str	w8, [x9]
LBB2_770:
	ldr	w8, [sp, #1348]
	ldr	w9, [sp, #1344]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #1340]
	ldr	w8, [sp, #1336]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #1336]
	ldr	w8, [sp, #1332]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #1332]
	ldr	w8, [sp, #1336]
	ldr	w9, [sp, #1332]
	str	w8, [sp, #1512]
	str	w9, [sp, #1508]
	add	x8, sp, #1328
	str	x8, [x19, #1272]
	add	x8, sp, #1324
	str	x8, [x19, #1264]
	ldr	w8, [sp, #1512]
	strh	w8, [sp, #1484]
	ldr	w8, [sp, #1512]
	lsr	w8, w8, #16
	strh	w8, [sp, #1486]
	ldr	w8, [sp, #1508]
	strh	w8, [sp, #1480]
	ldr	w8, [sp, #1508]
	lsr	w8, w8, #16
	strh	w8, [sp, #1482]
	ldrh	w8, [sp, #1484]
	ldrh	w9, [sp, #1480]
	mul	w8, w8, w9
	str	w8, [sp, #1464]
	ldrh	w8, [sp, #1484]
	ldrh	w9, [sp, #1482]
	mul	w8, w8, w9
	str	w8, [sp, #1472]
	ldrh	w8, [sp, #1486]
	ldrh	w9, [sp, #1480]
	mul	w8, w8, w9
	str	w8, [sp, #1468]
	ldrh	w8, [sp, #1486]
	ldrh	w9, [sp, #1482]
	mul	w8, w8, w9
	str	w8, [sp, #1476]
	ldr	w8, [sp, #1468]
	ldr	w9, [sp, #1472]
	add	w8, w9, w8
	str	w8, [sp, #1472]
	ldr	w8, [sp, #1472]
	ldr	w9, [sp, #1468]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #1472]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #1476]
	add	w8, w9, w8
	str	w8, [sp, #1476]
	ldr	w8, [sp, #1472]
	lsl	w8, w8, #16
	str	w8, [sp, #1472]
	ldr	w8, [sp, #1472]
	ldr	w9, [sp, #1464]
	add	w8, w9, w8
	str	w8, [sp, #1464]
	ldr	w8, [sp, #1464]
	ldr	w9, [sp, #1472]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #1476]
	add	w8, w9, w8
	str	w8, [sp, #1476]
	ldr	w8, [sp, #1464]
	ldr	x9, [x19, #1264]
	str	w8, [x9]
	ldr	w8, [sp, #1476]
	ldr	x9, [x19, #1272]
	str	w8, [x9]
	ldr	w8, [sp, #1324]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #1328]
	orr	w8, w9, w8
	str	w8, [sp, #1328]
	ldr	w8, [sp, #1328]
	cmp	wzr, w8, lsl #1
	b.gt	LBB2_772
; %bb.771:
	ldr	w8, [sp, #1328]
	lsl	w8, w8, #1
	str	w8, [sp, #1328]
	ldr	w8, [sp, #1340]
	sub	w8, w8, #1
	str	w8, [sp, #1340]
LBB2_772:
	ldr	w8, [sp, #1352]
	ldr	w9, [sp, #1340]
	ldr	w10, [sp, #1328]
	str	w8, [sp, #1404]
	str	w9, [sp, #1400]
	str	w10, [sp, #1396]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1392]
	ldr	w8, [sp, #1392]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1388]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1384]
	ldr	w8, [sp, #1388]
	cbnz	w8, LBB2_784
; %bb.773:
	ldr	w8, [sp, #1392]
	cmp	w8, #1
	b.ne	LBB2_775
; %bb.774:
	str	wzr, [sp, #1384]
	b	LBB2_783
LBB2_775:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1384]
	ldr	w8, [sp, #1404]
	cbz	w8, LBB2_779
; %bb.776:
	ldr	w8, [sp, #1392]
	cmp	w8, #3
	b.ne	LBB2_778
; %bb.777:
	str	wzr, [sp, #1384]
LBB2_778:
	b	LBB2_782
LBB2_779:
	ldr	w8, [sp, #1392]
	cmp	w8, #2
	b.ne	LBB2_781
; %bb.780:
	str	wzr, [sp, #1384]
LBB2_781:
	b	LBB2_782
LBB2_782:
	b	LBB2_783
LBB2_783:
	b	LBB2_784
LBB2_784:
	ldr	w8, [sp, #1396]
	and	w8, w8, #0x7f
	str	w8, [sp, #1380]
	ldr	w8, [sp, #1400]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB2_804
; %bb.785:
	ldr	w8, [sp, #1400]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB2_788
; %bb.786:
	ldr	w8, [sp, #1400]
	cmp	w8, #253
	b.ne	LBB2_789
; %bb.787:
	ldr	w8, [sp, #1396]
	ldr	w9, [sp, #1384]
	add	w8, w8, w9
	tbz	w8, #31, LBB2_789
LBB2_788:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1460]
	ldr	w8, [sp, #1460]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1404]
	str	w8, [sp, #1456]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1452]
	str	wzr, [sp, #1448]
	ldr	w8, [sp, #1456]
	ldr	w9, [sp, #1452]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1448]
	add	w8, w8, w9
	ldr	w9, [sp, #1384]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1408]
	b	LBB2_809
LBB2_789:
	ldr	w8, [sp, #1400]
	tbz	w8, #31, LBB2_803
; %bb.790:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB2_793
; %bb.791:
	ldr	w9, [sp, #1400]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB2_793
; %bb.792:
	ldr	w8, [sp, #1396]
	ldr	w9, [sp, #1384]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB2_793:
	and	w8, w8, #0x1
	str	w8, [sp, #1376]
	ldr	w8, [sp, #1396]
	ldr	w9, [sp, #1400]
	neg	w9, w9
	str	w8, [sp, #1444]
	str	w9, [sp, #1440]
	add	x8, sp, #1396
	str	x8, [x19, #1208]
	ldr	w8, [sp, #1440]
	cbnz	w8, LBB2_795
; %bb.794:
	ldr	w8, [sp, #1444]
	str	w8, [sp, #1428]
	b	LBB2_799
LBB2_795:
	ldr	w8, [sp, #1440]
	cmp	w8, #32
	b.ge	LBB2_797
; %bb.796:
	ldr	w8, [sp, #1444]
	ldr	w9, [sp, #1440]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1444]
	ldr	w10, [sp, #1440]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1428]
	b	LBB2_798
LBB2_797:
	ldr	w8, [sp, #1444]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1428]
LBB2_798:
	b	LBB2_799
LBB2_799:                               ; %shift32RightJamming.exit35
	ldr	w8, [sp, #1428]
	ldr	x9, [x19, #1208]
	str	w8, [x9]
	str	wzr, [sp, #1400]
	ldr	w8, [sp, #1396]
	and	w8, w8, #0x7f
	str	w8, [sp, #1380]
	ldr	w8, [sp, #1376]
	cbz	w8, LBB2_802
; %bb.800:
	ldr	w8, [sp, #1380]
	cbz	w8, LBB2_802
; %bb.801:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1424]
	ldr	w8, [sp, #1424]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_802:
	b	LBB2_803
LBB2_803:
	b	LBB2_804
LBB2_804:
	ldr	w8, [sp, #1380]
	cbz	w8, LBB2_806
; %bb.805:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_806:
	ldr	w8, [sp, #1396]
	ldr	w9, [sp, #1384]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1396]
	ldr	w8, [sp, #1380]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1388]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1396]
	and	w8, w9, w8
	str	w8, [sp, #1396]
	ldr	w8, [sp, #1396]
	cbnz	w8, LBB2_808
; %bb.807:
	str	wzr, [sp, #1400]
LBB2_808:
	ldr	w8, [sp, #1404]
	ldr	w9, [sp, #1400]
	ldr	w10, [sp, #1396]
	str	w8, [sp, #1420]
	str	w9, [sp, #1416]
	str	w10, [sp, #1412]
	ldr	w8, [sp, #1420]
	ldr	w9, [sp, #1416]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1412]
	add	w8, w8, w9
	str	w8, [sp, #1408]
LBB2_809:                               ; %roundAndPackFloat32.exit34
	ldr	w8, [sp, #1408]
	str	w8, [sp, #1372]
LBB2_810:                               ; %float32_mul.exit33
	ldr	w8, [sp, #1372]
	fmov	s1, w8
	ldr	s2, [sp, #8]
	fmov	w8, s1
	fmov	w9, s2
	str	w8, [sp, #928]
	str	w9, [sp, #924]
	ldr	w8, [sp, #928]
	str	w8, [sp, #1320]
	ldr	w8, [sp, #1320]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #896]
	ldr	w8, [sp, #928]
	str	w8, [sp, #1316]
	ldr	w8, [sp, #1316]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #908]
	ldr	w8, [sp, #928]
	str	w8, [sp, #1312]
	ldr	w8, [sp, #1312]
	lsr	w8, w8, #31
	str	w8, [sp, #920]
	ldr	w8, [sp, #924]
	str	w8, [sp, #1308]
	ldr	w8, [sp, #1308]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #892]
	ldr	w8, [sp, #924]
	str	w8, [sp, #1304]
	ldr	w8, [sp, #1304]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #904]
	ldr	w8, [sp, #924]
	str	w8, [sp, #1300]
	ldr	w8, [sp, #1300]
	lsr	w8, w8, #31
	str	w8, [sp, #916]
	ldr	w8, [sp, #920]
	ldr	w9, [sp, #916]
	eor	w8, w8, w9
	str	w8, [sp, #912]
	ldr	w8, [sp, #908]
	cmp	w8, #255
	b.ne	LBB2_844
; %bb.811:
	ldr	w8, [sp, #896]
	cbnz	w8, LBB2_814
; %bb.812:
	ldr	w8, [sp, #904]
	cmp	w8, #255
	b.ne	LBB2_841
; %bb.813:
	ldr	w8, [sp, #892]
	cbz	w8, LBB2_841
LBB2_814:
	ldr	w8, [sp, #928]
	ldr	w9, [sp, #924]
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
	b.ne	LBB2_816
; %bb.815:
	ldr	w8, [sp, #1292]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_816:                               ; %float32_is_signaling_nan.exit32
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
	b.ne	LBB2_818
; %bb.817:
	ldr	w8, [sp, #1284]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_818:                               ; %float32_is_signaling_nan.exit31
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
	cbz	w8, LBB2_820
; %bb.819:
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
LBB2_820:
	ldr	w8, [sp, #1260]
	cbz	w8, LBB2_827
; %bb.821:
	ldr	w8, [sp, #1252]
	cbz	w8, LBB2_823
; %bb.822:
	b	LBB2_831
LBB2_823:
	ldr	w8, [sp, #1256]
	cbz	w8, LBB2_825
; %bb.824:
	ldr	w8, [sp, #1268]
	b	LBB2_826
LBB2_825:
	ldr	w8, [sp, #1272]
LBB2_826:
	str	w8, [sp, #1276]
	b	LBB2_840
LBB2_827:
	ldr	w8, [sp, #1264]
	cbz	w8, LBB2_839
; %bb.828:
	ldr	w8, [sp, #1252]
	ldr	w9, [sp, #1256]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_830
; %bb.829:
	ldr	w8, [sp, #1272]
	str	w8, [sp, #1276]
	b	LBB2_840
LBB2_830:
	b	LBB2_831
LBB2_831:
	ldr	w8, [sp, #1272]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1268]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_833
; %bb.832:
	ldr	w8, [sp, #1268]
	str	w8, [sp, #1276]
	b	LBB2_840
LBB2_833:
	ldr	w8, [sp, #1268]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1272]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_835
; %bb.834:
	ldr	w8, [sp, #1272]
	str	w8, [sp, #1276]
	b	LBB2_840
LBB2_835:
	ldr	w8, [sp, #1272]
	ldr	w9, [sp, #1268]
	cmp	w8, w9
	b.hs	LBB2_837
; %bb.836:
	ldr	w8, [sp, #1272]
	b	LBB2_838
LBB2_837:
	ldr	w8, [sp, #1268]
LBB2_838:
	str	w8, [sp, #1276]
	b	LBB2_840
LBB2_839:
	ldr	w8, [sp, #1268]
	str	w8, [sp, #1276]
LBB2_840:                               ; %propagateFloat32NaN.exit30
	ldr	w8, [sp, #1276]
	str	w8, [sp, #932]
	b	LBB2_932
LBB2_841:
	ldr	w8, [sp, #904]
	ldr	w9, [sp, #892]
	orr	w8, w8, w9
	cbnz	w8, LBB2_843
; %bb.842:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1248]
	ldr	w8, [sp, #1248]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #932]
	b	LBB2_932
LBB2_843:
	ldr	w8, [sp, #912]
	str	w8, [sp, #1244]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1240]
	str	wzr, [sp, #1236]
	ldr	w8, [sp, #1244]
	ldr	w9, [sp, #1240]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1236]
	add	w8, w8, w9
	str	w8, [sp, #932]
	b	LBB2_932
LBB2_844:
	ldr	w8, [sp, #904]
	cmp	w8, #255
	b.ne	LBB2_876
; %bb.845:
	ldr	w8, [sp, #892]
	cbz	w8, LBB2_873
; %bb.846:
	ldr	w8, [sp, #928]
	ldr	w9, [sp, #924]
	str	w8, [sp, #1208]
	str	w9, [sp, #1204]
	ldr	w8, [sp, #1208]
	str	w8, [sp, #1232]
	ldr	w8, [sp, #1232]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1200]
	ldr	w8, [sp, #1208]
	str	w8, [sp, #1228]
	ldr	w8, [sp, #1228]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_848
; %bb.847:
	ldr	w8, [sp, #1228]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_848:                               ; %float32_is_signaling_nan.exit29
	and	w8, w8, #0x1
	str	w8, [sp, #1196]
	ldr	w8, [sp, #1204]
	str	w8, [sp, #1224]
	ldr	w8, [sp, #1224]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1192]
	ldr	w8, [sp, #1204]
	str	w8, [sp, #1220]
	ldr	w8, [sp, #1220]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_850
; %bb.849:
	ldr	w8, [sp, #1220]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_850:                               ; %float32_is_signaling_nan.exit28
	and	w8, w8, #0x1
	str	w8, [sp, #1188]
	ldr	w8, [sp, #1208]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1208]
	ldr	w8, [sp, #1204]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1204]
	ldr	w8, [sp, #1196]
	ldr	w9, [sp, #1188]
	orr	w8, w8, w9
	cbz	w8, LBB2_852
; %bb.851:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1216]
	ldr	w8, [sp, #1216]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_852:
	ldr	w8, [sp, #1196]
	cbz	w8, LBB2_859
; %bb.853:
	ldr	w8, [sp, #1188]
	cbz	w8, LBB2_855
; %bb.854:
	b	LBB2_863
LBB2_855:
	ldr	w8, [sp, #1192]
	cbz	w8, LBB2_857
; %bb.856:
	ldr	w8, [sp, #1204]
	b	LBB2_858
LBB2_857:
	ldr	w8, [sp, #1208]
LBB2_858:
	str	w8, [sp, #1212]
	b	LBB2_872
LBB2_859:
	ldr	w8, [sp, #1200]
	cbz	w8, LBB2_871
; %bb.860:
	ldr	w8, [sp, #1188]
	ldr	w9, [sp, #1192]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_862
; %bb.861:
	ldr	w8, [sp, #1208]
	str	w8, [sp, #1212]
	b	LBB2_872
LBB2_862:
	b	LBB2_863
LBB2_863:
	ldr	w8, [sp, #1208]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1204]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_865
; %bb.864:
	ldr	w8, [sp, #1204]
	str	w8, [sp, #1212]
	b	LBB2_872
LBB2_865:
	ldr	w8, [sp, #1204]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1208]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_867
; %bb.866:
	ldr	w8, [sp, #1208]
	str	w8, [sp, #1212]
	b	LBB2_872
LBB2_867:
	ldr	w8, [sp, #1208]
	ldr	w9, [sp, #1204]
	cmp	w8, w9
	b.hs	LBB2_869
; %bb.868:
	ldr	w8, [sp, #1208]
	b	LBB2_870
LBB2_869:
	ldr	w8, [sp, #1204]
LBB2_870:
	str	w8, [sp, #1212]
	b	LBB2_872
LBB2_871:
	ldr	w8, [sp, #1204]
	str	w8, [sp, #1212]
LBB2_872:                               ; %propagateFloat32NaN.exit27
	ldr	w8, [sp, #1212]
	str	w8, [sp, #932]
	b	LBB2_932
LBB2_873:
	ldr	w8, [sp, #908]
	ldr	w9, [sp, #896]
	orr	w8, w8, w9
	cbnz	w8, LBB2_875
; %bb.874:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1184]
	ldr	w8, [sp, #1184]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #932]
	b	LBB2_932
LBB2_875:
	ldr	w8, [sp, #912]
	str	w8, [sp, #1180]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1176]
	str	wzr, [sp, #1172]
	ldr	w8, [sp, #1180]
	ldr	w9, [sp, #1176]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1172]
	add	w8, w8, w9
	str	w8, [sp, #932]
	b	LBB2_932
LBB2_876:
	ldr	w8, [sp, #908]
	cbnz	w8, LBB2_884
; %bb.877:
	ldr	w8, [sp, #896]
	cbnz	w8, LBB2_879
; %bb.878:
	ldr	w8, [sp, #912]
	str	w8, [sp, #1168]
	str	wzr, [sp, #1164]
	str	wzr, [sp, #1160]
	ldr	w8, [sp, #1168]
	ldr	w9, [sp, #1164]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1160]
	add	w8, w8, w9
	str	w8, [sp, #932]
	b	LBB2_932
LBB2_879:
	ldr	w8, [sp, #896]
	str	w8, [sp, #1148]
	add	x8, sp, #908
	str	x8, [x19, #912]
	add	x8, sp, #896
	str	x8, [x19, #904]
	ldr	w8, [sp, #1148]
	str	w8, [sp, #1156]
	str	wzr, [sp, #1152]
	ldr	w8, [sp, #1156]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_881
; %bb.880:
	ldr	w8, [sp, #1152]
	add	w8, w8, #16
	str	w8, [sp, #1152]
	ldr	w8, [sp, #1156]
	lsl	w8, w8, #16
	str	w8, [sp, #1156]
LBB2_881:
	ldr	w8, [sp, #1156]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_883
; %bb.882:
	ldr	w8, [sp, #1152]
	add	w8, w8, #8
	str	w8, [sp, #1152]
	ldr	w8, [sp, #1156]
	lsl	w8, w8, #8
	str	w8, [sp, #1156]
LBB2_883:                               ; %countLeadingZeros32.exit26
	ldr	w8, [sp, #1156]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1152]
	add	w8, w9, w8
	str	w8, [sp, #1152]
	ldr	w8, [sp, #1152]
	sub	w8, w8, #8
	str	w8, [sp, #1124]
	ldr	w8, [sp, #1148]
	ldr	w9, [sp, #1124]
	lsl	w8, w8, w9
	ldr	x9, [x19, #904]
	str	w8, [x9]
	ldr	w8, [sp, #1124]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #912]
	str	w8, [x9]
LBB2_884:
	ldr	w8, [sp, #904]
	cbnz	w8, LBB2_892
; %bb.885:
	ldr	w8, [sp, #892]
	cbnz	w8, LBB2_887
; %bb.886:
	ldr	w8, [sp, #912]
	str	w8, [sp, #1120]
	str	wzr, [sp, #1116]
	str	wzr, [sp, #1112]
	ldr	w8, [sp, #1120]
	ldr	w9, [sp, #1116]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1112]
	add	w8, w8, w9
	str	w8, [sp, #932]
	b	LBB2_932
LBB2_887:
	ldr	w8, [sp, #892]
	str	w8, [sp, #1100]
	add	x8, sp, #904
	str	x8, [x19, #864]
	add	x8, sp, #892
	str	x8, [x19, #856]
	ldr	w8, [sp, #1100]
	str	w8, [sp, #1108]
	str	wzr, [sp, #1104]
	ldr	w8, [sp, #1108]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_889
; %bb.888:
	ldr	w8, [sp, #1104]
	add	w8, w8, #16
	str	w8, [sp, #1104]
	ldr	w8, [sp, #1108]
	lsl	w8, w8, #16
	str	w8, [sp, #1108]
LBB2_889:
	ldr	w8, [sp, #1108]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_891
; %bb.890:
	ldr	w8, [sp, #1104]
	add	w8, w8, #8
	str	w8, [sp, #1104]
	ldr	w8, [sp, #1108]
	lsl	w8, w8, #8
	str	w8, [sp, #1108]
LBB2_891:                               ; %countLeadingZeros32.exit25
	ldr	w8, [sp, #1108]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1104]
	add	w8, w9, w8
	str	w8, [sp, #1104]
	ldr	w8, [sp, #1104]
	sub	w8, w8, #8
	str	w8, [sp, #1076]
	ldr	w8, [sp, #1100]
	ldr	w9, [sp, #1076]
	lsl	w8, w8, w9
	ldr	x9, [x19, #856]
	str	w8, [x9]
	ldr	w8, [sp, #1076]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #864]
	str	w8, [x9]
LBB2_892:
	ldr	w8, [sp, #908]
	ldr	w9, [sp, #904]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #900]
	ldr	w8, [sp, #896]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #896]
	ldr	w8, [sp, #892]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #892]
	ldr	w8, [sp, #896]
	ldr	w9, [sp, #892]
	str	w8, [sp, #1072]
	str	w9, [sp, #1068]
	add	x8, sp, #888
	str	x8, [x19, #832]
	add	x8, sp, #884
	str	x8, [x19, #824]
	ldr	w8, [sp, #1072]
	strh	w8, [sp, #1044]
	ldr	w8, [sp, #1072]
	lsr	w8, w8, #16
	strh	w8, [sp, #1046]
	ldr	w8, [sp, #1068]
	strh	w8, [sp, #1040]
	ldr	w8, [sp, #1068]
	lsr	w8, w8, #16
	strh	w8, [sp, #1042]
	ldrh	w8, [sp, #1044]
	ldrh	w9, [sp, #1040]
	mul	w8, w8, w9
	str	w8, [sp, #1024]
	ldrh	w8, [sp, #1044]
	ldrh	w9, [sp, #1042]
	mul	w8, w8, w9
	str	w8, [sp, #1032]
	ldrh	w8, [sp, #1046]
	ldrh	w9, [sp, #1040]
	mul	w8, w8, w9
	str	w8, [sp, #1028]
	ldrh	w8, [sp, #1046]
	ldrh	w9, [sp, #1042]
	mul	w8, w8, w9
	str	w8, [sp, #1036]
	ldr	w8, [sp, #1028]
	ldr	w9, [sp, #1032]
	add	w8, w9, w8
	str	w8, [sp, #1032]
	ldr	w8, [sp, #1032]
	ldr	w9, [sp, #1028]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #1032]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #1036]
	add	w8, w9, w8
	str	w8, [sp, #1036]
	ldr	w8, [sp, #1032]
	lsl	w8, w8, #16
	str	w8, [sp, #1032]
	ldr	w8, [sp, #1032]
	ldr	w9, [sp, #1024]
	add	w8, w9, w8
	str	w8, [sp, #1024]
	ldr	w8, [sp, #1024]
	ldr	w9, [sp, #1032]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #1036]
	add	w8, w9, w8
	str	w8, [sp, #1036]
	ldr	w8, [sp, #1024]
	ldr	x9, [x19, #824]
	str	w8, [x9]
	ldr	w8, [sp, #1036]
	ldr	x9, [x19, #832]
	str	w8, [x9]
	ldr	w8, [sp, #884]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #888]
	orr	w8, w9, w8
	str	w8, [sp, #888]
	ldr	w8, [sp, #888]
	cmp	wzr, w8, lsl #1
	b.gt	LBB2_894
; %bb.893:
	ldr	w8, [sp, #888]
	lsl	w8, w8, #1
	str	w8, [sp, #888]
	ldr	w8, [sp, #900]
	sub	w8, w8, #1
	str	w8, [sp, #900]
LBB2_894:
	ldr	w8, [sp, #912]
	ldr	w9, [sp, #900]
	ldr	w10, [sp, #888]
	str	w8, [sp, #964]
	str	w9, [sp, #960]
	str	w10, [sp, #956]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #952]
	ldr	w8, [sp, #952]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #948]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #944]
	ldr	w8, [sp, #948]
	cbnz	w8, LBB2_906
; %bb.895:
	ldr	w8, [sp, #952]
	cmp	w8, #1
	b.ne	LBB2_897
; %bb.896:
	str	wzr, [sp, #944]
	b	LBB2_905
LBB2_897:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #944]
	ldr	w8, [sp, #964]
	cbz	w8, LBB2_901
; %bb.898:
	ldr	w8, [sp, #952]
	cmp	w8, #3
	b.ne	LBB2_900
; %bb.899:
	str	wzr, [sp, #944]
LBB2_900:
	b	LBB2_904
LBB2_901:
	ldr	w8, [sp, #952]
	cmp	w8, #2
	b.ne	LBB2_903
; %bb.902:
	str	wzr, [sp, #944]
LBB2_903:
	b	LBB2_904
LBB2_904:
	b	LBB2_905
LBB2_905:
	b	LBB2_906
LBB2_906:
	ldr	w8, [sp, #956]
	and	w8, w8, #0x7f
	str	w8, [sp, #940]
	ldr	w8, [sp, #960]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB2_926
; %bb.907:
	ldr	w8, [sp, #960]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB2_910
; %bb.908:
	ldr	w8, [sp, #960]
	cmp	w8, #253
	b.ne	LBB2_911
; %bb.909:
	ldr	w8, [sp, #956]
	ldr	w9, [sp, #944]
	add	w8, w8, w9
	tbz	w8, #31, LBB2_911
LBB2_910:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1020]
	ldr	w8, [sp, #1020]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #964]
	str	w8, [sp, #1016]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1012]
	str	wzr, [sp, #1008]
	ldr	w8, [sp, #1016]
	ldr	w9, [sp, #1012]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1008]
	add	w8, w8, w9
	ldr	w9, [sp, #944]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #968]
	b	LBB2_931
LBB2_911:
	ldr	w8, [sp, #960]
	tbz	w8, #31, LBB2_925
; %bb.912:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB2_915
; %bb.913:
	ldr	w9, [sp, #960]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB2_915
; %bb.914:
	ldr	w8, [sp, #956]
	ldr	w9, [sp, #944]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB2_915:
	and	w8, w8, #0x1
	str	w8, [sp, #936]
	ldr	w8, [sp, #956]
	ldr	w9, [sp, #960]
	neg	w9, w9
	str	w8, [sp, #1004]
	str	w9, [sp, #1000]
	add	x8, sp, #956
	str	x8, [x19, #768]
	ldr	w8, [sp, #1000]
	cbnz	w8, LBB2_917
; %bb.916:
	ldr	w8, [sp, #1004]
	str	w8, [sp, #988]
	b	LBB2_921
LBB2_917:
	ldr	w8, [sp, #1000]
	cmp	w8, #32
	b.ge	LBB2_919
; %bb.918:
	ldr	w8, [sp, #1004]
	ldr	w9, [sp, #1000]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1004]
	ldr	w10, [sp, #1000]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #988]
	b	LBB2_920
LBB2_919:
	ldr	w8, [sp, #1004]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #988]
LBB2_920:
	b	LBB2_921
LBB2_921:                               ; %shift32RightJamming.exit24
	ldr	w8, [sp, #988]
	ldr	x9, [x19, #768]
	str	w8, [x9]
	str	wzr, [sp, #960]
	ldr	w8, [sp, #956]
	and	w8, w8, #0x7f
	str	w8, [sp, #940]
	ldr	w8, [sp, #936]
	cbz	w8, LBB2_924
; %bb.922:
	ldr	w8, [sp, #940]
	cbz	w8, LBB2_924
; %bb.923:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #984]
	ldr	w8, [sp, #984]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_924:
	b	LBB2_925
LBB2_925:
	b	LBB2_926
LBB2_926:
	ldr	w8, [sp, #940]
	cbz	w8, LBB2_928
; %bb.927:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_928:
	ldr	w8, [sp, #956]
	ldr	w9, [sp, #944]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #956]
	ldr	w8, [sp, #940]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #948]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #956]
	and	w8, w9, w8
	str	w8, [sp, #956]
	ldr	w8, [sp, #956]
	cbnz	w8, LBB2_930
; %bb.929:
	str	wzr, [sp, #960]
LBB2_930:
	ldr	w8, [sp, #964]
	ldr	w9, [sp, #960]
	ldr	w10, [sp, #956]
	str	w8, [sp, #980]
	str	w9, [sp, #976]
	str	w10, [sp, #972]
	ldr	w8, [sp, #980]
	ldr	w9, [sp, #976]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #972]
	add	w8, w8, w9
	str	w8, [sp, #968]
LBB2_931:                               ; %roundAndPackFloat32.exit23
	ldr	w8, [sp, #968]
	str	w8, [sp, #932]
LBB2_932:                               ; %float32_mul.exit
	ldr	w8, [sp, #932]
	fmov	s1, w8
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #116]
	str	w9, [sp, #112]
	ldr	w8, [sp, #116]
	str	w8, [sp, #880]
	ldr	w8, [sp, #880]
	lsr	w8, w8, #31
	str	w8, [sp, #108]
	ldr	w8, [sp, #112]
	str	w8, [sp, #876]
	ldr	w8, [sp, #876]
	lsr	w8, w8, #31
	str	w8, [sp, #104]
	ldr	w8, [sp, #108]
	ldr	w9, [sp, #104]
	cmp	w8, w9
	b.ne	LBB2_1097
; %bb.933:
	ldr	w8, [sp, #116]
	ldr	w9, [sp, #112]
	ldr	w10, [sp, #108]
	str	w8, [sp, #520]
	str	w9, [sp, #516]
	str	w10, [sp, #512]
	ldr	w8, [sp, #520]
	str	w8, [sp, #872]
	ldr	w8, [sp, #872]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #496]
	ldr	w8, [sp, #520]
	str	w8, [sp, #868]
	ldr	w8, [sp, #868]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #508]
	ldr	w8, [sp, #516]
	str	w8, [sp, #864]
	ldr	w8, [sp, #864]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #492]
	ldr	w8, [sp, #516]
	str	w8, [sp, #860]
	ldr	w8, [sp, #860]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #504]
	ldr	w8, [sp, #508]
	ldr	w9, [sp, #504]
	sub	w8, w8, w9
	str	w8, [sp, #484]
	ldr	w8, [sp, #496]
	lsl	w8, w8, #7
	str	w8, [sp, #496]
	ldr	w8, [sp, #492]
	lsl	w8, w8, #7
	str	w8, [sp, #492]
	ldr	w8, [sp, #484]
	cmp	wzr, w8
	b.ge	LBB2_935
; %bb.934:
	ldr	w8, [sp, #508]
	cmp	w8, #255
	b.eq	LBB2_1014
	b	LBB2_1043
LBB2_935:
	ldr	w8, [sp, #484]
	tbz	w8, #31, LBB2_937
; %bb.936:
	ldr	w8, [sp, #504]
	cmp	w8, #255
	b.eq	LBB2_974
	b	LBB2_1003
LBB2_937:
	ldr	w8, [sp, #508]
	cmp	w8, #255
	b.ne	LBB2_967
; %bb.938:
	ldr	w8, [sp, #496]
	ldr	w9, [sp, #492]
	orr	w8, w8, w9
	cbz	w8, LBB2_966
; %bb.939:
	ldr	w8, [sp, #520]
	ldr	w9, [sp, #516]
	str	w8, [sp, #832]
	str	w9, [sp, #828]
	ldr	w8, [sp, #832]
	str	w8, [sp, #856]
	ldr	w8, [sp, #856]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #824]
	ldr	w8, [sp, #832]
	str	w8, [sp, #852]
	ldr	w8, [sp, #852]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_941
; %bb.940:
	ldr	w8, [sp, #852]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_941:                               ; %float32_is_signaling_nan.exit22
	and	w8, w8, #0x1
	str	w8, [sp, #820]
	ldr	w8, [sp, #828]
	str	w8, [sp, #848]
	ldr	w8, [sp, #848]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #816]
	ldr	w8, [sp, #828]
	str	w8, [sp, #844]
	ldr	w8, [sp, #844]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_943
; %bb.942:
	ldr	w8, [sp, #844]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_943:                               ; %float32_is_signaling_nan.exit21
	and	w8, w8, #0x1
	str	w8, [sp, #812]
	ldr	w8, [sp, #832]
	orr	w8, w8, #0x400000
	str	w8, [sp, #832]
	ldr	w8, [sp, #828]
	orr	w8, w8, #0x400000
	str	w8, [sp, #828]
	ldr	w8, [sp, #820]
	ldr	w9, [sp, #812]
	orr	w8, w8, w9
	cbz	w8, LBB2_945
; %bb.944:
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
LBB2_945:
	ldr	w8, [sp, #820]
	cbz	w8, LBB2_952
; %bb.946:
	ldr	w8, [sp, #812]
	cbz	w8, LBB2_948
; %bb.947:
	b	LBB2_956
LBB2_948:
	ldr	w8, [sp, #816]
	cbz	w8, LBB2_950
; %bb.949:
	ldr	w8, [sp, #828]
	b	LBB2_951
LBB2_950:
	ldr	w8, [sp, #832]
LBB2_951:
	str	w8, [sp, #836]
	b	LBB2_965
LBB2_952:
	ldr	w8, [sp, #824]
	cbz	w8, LBB2_964
; %bb.953:
	ldr	w8, [sp, #812]
	ldr	w9, [sp, #816]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_955
; %bb.954:
	ldr	w8, [sp, #832]
	str	w8, [sp, #836]
	b	LBB2_965
LBB2_955:
	b	LBB2_956
LBB2_956:
	ldr	w8, [sp, #832]
	lsl	w8, w8, #1
	ldr	w9, [sp, #828]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_958
; %bb.957:
	ldr	w8, [sp, #828]
	str	w8, [sp, #836]
	b	LBB2_965
LBB2_958:
	ldr	w8, [sp, #828]
	lsl	w8, w8, #1
	ldr	w9, [sp, #832]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_960
; %bb.959:
	ldr	w8, [sp, #832]
	str	w8, [sp, #836]
	b	LBB2_965
LBB2_960:
	ldr	w8, [sp, #832]
	ldr	w9, [sp, #828]
	cmp	w8, w9
	b.hs	LBB2_962
; %bb.961:
	ldr	w8, [sp, #832]
	b	LBB2_963
LBB2_962:
	ldr	w8, [sp, #828]
LBB2_963:
	str	w8, [sp, #836]
	b	LBB2_965
LBB2_964:
	ldr	w8, [sp, #828]
	str	w8, [sp, #836]
LBB2_965:                               ; %propagateFloat32NaN.exit20
	ldr	w8, [sp, #836]
	str	w8, [sp, #524]
	b	LBB2_1096
LBB2_966:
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
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #524]
	b	LBB2_1096
LBB2_967:
	ldr	w8, [sp, #508]
	cbnz	w8, LBB2_969
; %bb.968:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #508]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #504]
LBB2_969:
	ldr	w8, [sp, #492]
	ldr	w9, [sp, #496]
	cmp	w8, w9
	b.hs	LBB2_971
; %bb.970:
	b	LBB2_1053
LBB2_971:
	ldr	w8, [sp, #496]
	ldr	w9, [sp, #492]
	cmp	w8, w9
	b.hs	LBB2_973
; %bb.972:
	b	LBB2_1013
LBB2_973:
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #804]
	str	wzr, [sp, #800]
	str	wzr, [sp, #796]
	ldr	w8, [sp, #804]
	ldr	w9, [sp, #800]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #796]
	add	w8, w8, w9
	str	w8, [sp, #524]
	b	LBB2_1096
LBB2_974:
	ldr	w8, [sp, #492]
	cbz	w8, LBB2_1002
; %bb.975:
	ldr	w8, [sp, #520]
	ldr	w9, [sp, #516]
	str	w8, [sp, #768]
	str	w9, [sp, #764]
	ldr	w8, [sp, #768]
	str	w8, [sp, #792]
	ldr	w8, [sp, #792]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #760]
	ldr	w8, [sp, #768]
	str	w8, [sp, #788]
	ldr	w8, [sp, #788]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_977
; %bb.976:
	ldr	w8, [sp, #788]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_977:                               ; %float32_is_signaling_nan.exit19
	and	w8, w8, #0x1
	str	w8, [sp, #756]
	ldr	w8, [sp, #764]
	str	w8, [sp, #784]
	ldr	w8, [sp, #784]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #752]
	ldr	w8, [sp, #764]
	str	w8, [sp, #780]
	ldr	w8, [sp, #780]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_979
; %bb.978:
	ldr	w8, [sp, #780]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_979:                               ; %float32_is_signaling_nan.exit18
	and	w8, w8, #0x1
	str	w8, [sp, #748]
	ldr	w8, [sp, #768]
	orr	w8, w8, #0x400000
	str	w8, [sp, #768]
	ldr	w8, [sp, #764]
	orr	w8, w8, #0x400000
	str	w8, [sp, #764]
	ldr	w8, [sp, #756]
	ldr	w9, [sp, #748]
	orr	w8, w8, w9
	cbz	w8, LBB2_981
; %bb.980:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #776]
	ldr	w8, [sp, #776]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_981:
	ldr	w8, [sp, #756]
	cbz	w8, LBB2_988
; %bb.982:
	ldr	w8, [sp, #748]
	cbz	w8, LBB2_984
; %bb.983:
	b	LBB2_992
LBB2_984:
	ldr	w8, [sp, #752]
	cbz	w8, LBB2_986
; %bb.985:
	ldr	w8, [sp, #764]
	b	LBB2_987
LBB2_986:
	ldr	w8, [sp, #768]
LBB2_987:
	str	w8, [sp, #772]
	b	LBB2_1001
LBB2_988:
	ldr	w8, [sp, #760]
	cbz	w8, LBB2_1000
; %bb.989:
	ldr	w8, [sp, #748]
	ldr	w9, [sp, #752]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_991
; %bb.990:
	ldr	w8, [sp, #768]
	str	w8, [sp, #772]
	b	LBB2_1001
LBB2_991:
	b	LBB2_992
LBB2_992:
	ldr	w8, [sp, #768]
	lsl	w8, w8, #1
	ldr	w9, [sp, #764]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_994
; %bb.993:
	ldr	w8, [sp, #764]
	str	w8, [sp, #772]
	b	LBB2_1001
LBB2_994:
	ldr	w8, [sp, #764]
	lsl	w8, w8, #1
	ldr	w9, [sp, #768]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_996
; %bb.995:
	ldr	w8, [sp, #768]
	str	w8, [sp, #772]
	b	LBB2_1001
LBB2_996:
	ldr	w8, [sp, #768]
	ldr	w9, [sp, #764]
	cmp	w8, w9
	b.hs	LBB2_998
; %bb.997:
	ldr	w8, [sp, #768]
	b	LBB2_999
LBB2_998:
	ldr	w8, [sp, #764]
LBB2_999:
	str	w8, [sp, #772]
	b	LBB2_1001
LBB2_1000:
	ldr	w8, [sp, #764]
	str	w8, [sp, #772]
LBB2_1001:                              ; %propagateFloat32NaN.exit17
	ldr	w8, [sp, #772]
	str	w8, [sp, #524]
	b	LBB2_1096
LBB2_1002:
	ldr	w8, [sp, #512]
	eor	w8, w8, #0x1
	str	w8, [sp, #744]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #740]
	str	wzr, [sp, #736]
	ldr	w8, [sp, #744]
	ldr	w9, [sp, #740]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #736]
	add	w8, w8, w9
	str	w8, [sp, #524]
	b	LBB2_1096
LBB2_1003:
	ldr	w8, [sp, #508]
	cbnz	w8, LBB2_1005
; %bb.1004:
	ldr	w8, [sp, #484]
	add	w8, w8, #1
	str	w8, [sp, #484]
	b	LBB2_1006
LBB2_1005:
	ldr	w8, [sp, #496]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #496]
LBB2_1006:
	ldr	w8, [sp, #496]
	ldr	w9, [sp, #484]
	neg	w9, w9
	str	w8, [sp, #732]
	str	w9, [sp, #728]
	add	x8, sp, #496
	str	x8, [x19, #496]
	ldr	w8, [sp, #728]
	cbnz	w8, LBB2_1008
; %bb.1007:
	ldr	w8, [sp, #732]
	str	w8, [sp, #716]
	b	LBB2_1012
LBB2_1008:
	ldr	w8, [sp, #728]
	cmp	w8, #32
	b.ge	LBB2_1010
; %bb.1009:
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
	b	LBB2_1011
LBB2_1010:
	ldr	w8, [sp, #732]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #716]
LBB2_1011:
	b	LBB2_1012
LBB2_1012:                              ; %shift32RightJamming.exit16
	ldr	w8, [sp, #716]
	ldr	x9, [x19, #496]
	str	w8, [x9]
	ldr	w8, [sp, #492]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #492]
LBB2_1013:
	ldr	w8, [sp, #492]
	ldr	w9, [sp, #496]
	sub	w8, w8, w9
	str	w8, [sp, #488]
	ldr	w8, [sp, #504]
	str	w8, [sp, #500]
	ldr	w8, [sp, #512]
	eor	w8, w8, #0x1
	str	w8, [sp, #512]
	b	LBB2_1054
LBB2_1014:
	ldr	w8, [sp, #496]
	cbz	w8, LBB2_1042
; %bb.1015:
	ldr	w8, [sp, #520]
	ldr	w9, [sp, #516]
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
	b.ne	LBB2_1017
; %bb.1016:
	ldr	w8, [sp, #708]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_1017:                              ; %float32_is_signaling_nan.exit15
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
	b.ne	LBB2_1019
; %bb.1018:
	ldr	w8, [sp, #700]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_1019:                              ; %float32_is_signaling_nan.exit14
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
	cbz	w8, LBB2_1021
; %bb.1020:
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
LBB2_1021:
	ldr	w8, [sp, #676]
	cbz	w8, LBB2_1028
; %bb.1022:
	ldr	w8, [sp, #668]
	cbz	w8, LBB2_1024
; %bb.1023:
	b	LBB2_1032
LBB2_1024:
	ldr	w8, [sp, #672]
	cbz	w8, LBB2_1026
; %bb.1025:
	ldr	w8, [sp, #684]
	b	LBB2_1027
LBB2_1026:
	ldr	w8, [sp, #688]
LBB2_1027:
	str	w8, [sp, #692]
	b	LBB2_1041
LBB2_1028:
	ldr	w8, [sp, #680]
	cbz	w8, LBB2_1040
; %bb.1029:
	ldr	w8, [sp, #668]
	ldr	w9, [sp, #672]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_1031
; %bb.1030:
	ldr	w8, [sp, #688]
	str	w8, [sp, #692]
	b	LBB2_1041
LBB2_1031:
	b	LBB2_1032
LBB2_1032:
	ldr	w8, [sp, #688]
	lsl	w8, w8, #1
	ldr	w9, [sp, #684]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_1034
; %bb.1033:
	ldr	w8, [sp, #684]
	str	w8, [sp, #692]
	b	LBB2_1041
LBB2_1034:
	ldr	w8, [sp, #684]
	lsl	w8, w8, #1
	ldr	w9, [sp, #688]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_1036
; %bb.1035:
	ldr	w8, [sp, #688]
	str	w8, [sp, #692]
	b	LBB2_1041
LBB2_1036:
	ldr	w8, [sp, #688]
	ldr	w9, [sp, #684]
	cmp	w8, w9
	b.hs	LBB2_1038
; %bb.1037:
	ldr	w8, [sp, #688]
	b	LBB2_1039
LBB2_1038:
	ldr	w8, [sp, #684]
LBB2_1039:
	str	w8, [sp, #692]
	b	LBB2_1041
LBB2_1040:
	ldr	w8, [sp, #684]
	str	w8, [sp, #692]
LBB2_1041:                              ; %propagateFloat32NaN.exit13
	ldr	w8, [sp, #692]
	str	w8, [sp, #524]
	b	LBB2_1096
LBB2_1042:
	ldr	w8, [sp, #520]
	str	w8, [sp, #524]
	b	LBB2_1096
LBB2_1043:
	ldr	w8, [sp, #504]
	cbnz	w8, LBB2_1045
; %bb.1044:
	ldr	w8, [sp, #484]
	sub	w8, w8, #1
	str	w8, [sp, #484]
	b	LBB2_1046
LBB2_1045:
	ldr	w8, [sp, #492]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #492]
LBB2_1046:
	ldr	w8, [sp, #492]
	ldr	w9, [sp, #484]
	str	w8, [sp, #664]
	str	w9, [sp, #660]
	add	x8, sp, #492
	str	x8, [x19, #424]
	ldr	w8, [sp, #660]
	cbnz	w8, LBB2_1048
; %bb.1047:
	ldr	w8, [sp, #664]
	str	w8, [sp, #644]
	b	LBB2_1052
LBB2_1048:
	ldr	w8, [sp, #660]
	cmp	w8, #32
	b.ge	LBB2_1050
; %bb.1049:
	ldr	w8, [sp, #664]
	ldr	w9, [sp, #660]
	lsr	w8, w8, w9
	ldr	w9, [sp, #664]
	ldr	w10, [sp, #660]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #644]
	b	LBB2_1051
LBB2_1050:
	ldr	w8, [sp, #664]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #644]
LBB2_1051:
	b	LBB2_1052
LBB2_1052:                              ; %shift32RightJamming.exit12
	ldr	w8, [sp, #644]
	ldr	x9, [x19, #424]
	str	w8, [x9]
	ldr	w8, [sp, #496]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #496]
LBB2_1053:
	ldr	w8, [sp, #496]
	ldr	w9, [sp, #492]
	sub	w8, w8, w9
	str	w8, [sp, #488]
	ldr	w8, [sp, #508]
	str	w8, [sp, #500]
LBB2_1054:
	ldr	w8, [sp, #500]
	sub	w8, w8, #1
	str	w8, [sp, #500]
	ldr	w8, [sp, #512]
	ldr	w9, [sp, #500]
	ldr	w10, [sp, #488]
	str	w8, [sp, #540]
	str	w9, [sp, #536]
	str	w10, [sp, #532]
	ldr	w8, [sp, #532]
	str	w8, [sp, #640]
	str	wzr, [sp, #636]
	ldr	w8, [sp, #640]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB2_1056
; %bb.1055:
	ldr	w8, [sp, #636]
	add	w8, w8, #16
	str	w8, [sp, #636]
	ldr	w8, [sp, #640]
	lsl	w8, w8, #16
	str	w8, [sp, #640]
LBB2_1056:
	ldr	w8, [sp, #640]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB2_1058
; %bb.1057:
	ldr	w8, [sp, #636]
	add	w8, w8, #8
	str	w8, [sp, #636]
	ldr	w8, [sp, #640]
	lsl	w8, w8, #8
	str	w8, [sp, #640]
LBB2_1058:                              ; %countLeadingZeros32.exit
	ldr	w8, [sp, #640]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #636]
	add	w8, w9, w8
	str	w8, [sp, #636]
	ldr	w8, [sp, #636]
	sub	w8, w8, #1
	str	w8, [sp, #528]
	ldr	w8, [sp, #540]
	ldr	w9, [sp, #536]
	ldr	w10, [sp, #528]
	sub	w9, w9, w10
	ldr	w10, [sp, #532]
	ldr	w11, [sp, #528]
	lsl	w10, w10, w11
	str	w8, [sp, #572]
	str	w9, [sp, #568]
	str	w10, [sp, #564]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #560]
	ldr	w8, [sp, #560]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #556]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #552]
	ldr	w8, [sp, #556]
	cbnz	w8, LBB2_1070
; %bb.1059:
	ldr	w8, [sp, #560]
	cmp	w8, #1
	b.ne	LBB2_1061
; %bb.1060:
	str	wzr, [sp, #552]
	b	LBB2_1069
LBB2_1061:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #552]
	ldr	w8, [sp, #572]
	cbz	w8, LBB2_1065
; %bb.1062:
	ldr	w8, [sp, #560]
	cmp	w8, #3
	b.ne	LBB2_1064
; %bb.1063:
	str	wzr, [sp, #552]
LBB2_1064:
	b	LBB2_1068
LBB2_1065:
	ldr	w8, [sp, #560]
	cmp	w8, #2
	b.ne	LBB2_1067
; %bb.1066:
	str	wzr, [sp, #552]
LBB2_1067:
	b	LBB2_1068
LBB2_1068:
	b	LBB2_1069
LBB2_1069:
	b	LBB2_1070
LBB2_1070:
	ldr	w8, [sp, #564]
	and	w8, w8, #0x7f
	str	w8, [sp, #548]
	ldr	w8, [sp, #568]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB2_1090
; %bb.1071:
	ldr	w8, [sp, #568]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB2_1074
; %bb.1072:
	ldr	w8, [sp, #568]
	cmp	w8, #253
	b.ne	LBB2_1075
; %bb.1073:
	ldr	w8, [sp, #564]
	ldr	w9, [sp, #552]
	add	w8, w8, w9
	tbz	w8, #31, LBB2_1075
LBB2_1074:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #632]
	ldr	w8, [sp, #632]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #572]
	str	w8, [sp, #628]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #624]
	str	wzr, [sp, #620]
	ldr	w8, [sp, #628]
	ldr	w9, [sp, #624]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #620]
	add	w8, w8, w9
	ldr	w9, [sp, #552]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #576]
	b	LBB2_1095
LBB2_1075:
	ldr	w8, [sp, #568]
	tbz	w8, #31, LBB2_1089
; %bb.1076:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB2_1079
; %bb.1077:
	ldr	w9, [sp, #568]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB2_1079
; %bb.1078:
	ldr	w8, [sp, #564]
	ldr	w9, [sp, #552]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB2_1079:
	and	w8, w8, #0x1
	str	w8, [sp, #544]
	ldr	w8, [sp, #564]
	ldr	w9, [sp, #568]
	neg	w9, w9
	str	w8, [sp, #616]
	str	w9, [sp, #612]
	add	x8, sp, #564
	str	x8, [x19, #376]
	ldr	w8, [sp, #612]
	cbnz	w8, LBB2_1081
; %bb.1080:
	ldr	w8, [sp, #616]
	str	w8, [sp, #596]
	b	LBB2_1085
LBB2_1081:
	ldr	w8, [sp, #612]
	cmp	w8, #32
	b.ge	LBB2_1083
; %bb.1082:
	ldr	w8, [sp, #616]
	ldr	w9, [sp, #612]
	lsr	w8, w8, w9
	ldr	w9, [sp, #616]
	ldr	w10, [sp, #612]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #596]
	b	LBB2_1084
LBB2_1083:
	ldr	w8, [sp, #616]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #596]
LBB2_1084:
	b	LBB2_1085
LBB2_1085:                              ; %shift32RightJamming.exit11
	ldr	w8, [sp, #596]
	ldr	x9, [x19, #376]
	str	w8, [x9]
	str	wzr, [sp, #568]
	ldr	w8, [sp, #564]
	and	w8, w8, #0x7f
	str	w8, [sp, #548]
	ldr	w8, [sp, #544]
	cbz	w8, LBB2_1088
; %bb.1086:
	ldr	w8, [sp, #548]
	cbz	w8, LBB2_1088
; %bb.1087:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #592]
	ldr	w8, [sp, #592]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_1088:
	b	LBB2_1089
LBB2_1089:
	b	LBB2_1090
LBB2_1090:
	ldr	w8, [sp, #548]
	cbz	w8, LBB2_1092
; %bb.1091:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_1092:
	ldr	w8, [sp, #564]
	ldr	w9, [sp, #552]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #564]
	ldr	w8, [sp, #548]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #556]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #564]
	and	w8, w9, w8
	str	w8, [sp, #564]
	ldr	w8, [sp, #564]
	cbnz	w8, LBB2_1094
; %bb.1093:
	str	wzr, [sp, #568]
LBB2_1094:
	ldr	w8, [sp, #572]
	ldr	w9, [sp, #568]
	ldr	w10, [sp, #564]
	str	w8, [sp, #588]
	str	w9, [sp, #584]
	str	w10, [sp, #580]
	ldr	w8, [sp, #588]
	ldr	w9, [sp, #584]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #580]
	add	w8, w8, w9
	str	w8, [sp, #576]
LBB2_1095:                              ; %roundAndPackFloat32.exit10
	ldr	w8, [sp, #576]
	str	w8, [sp, #524]
LBB2_1096:                              ; %subFloat32Sigs.exit
	ldr	w8, [sp, #524]
	str	w8, [sp, #120]
	b	LBB2_1254
LBB2_1097:
	ldr	w8, [sp, #116]
	ldr	w9, [sp, #112]
	ldr	w10, [sp, #108]
	str	w8, [sp, #160]
	str	w9, [sp, #156]
	str	w10, [sp, #152]
	ldr	w8, [sp, #160]
	str	w8, [sp, #480]
	ldr	w8, [sp, #480]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #136]
	ldr	w8, [sp, #160]
	str	w8, [sp, #476]
	ldr	w8, [sp, #476]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #148]
	ldr	w8, [sp, #156]
	str	w8, [sp, #472]
	ldr	w8, [sp, #472]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #132]
	ldr	w8, [sp, #156]
	str	w8, [sp, #468]
	ldr	w8, [sp, #468]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #144]
	ldr	w8, [sp, #148]
	ldr	w9, [sp, #144]
	sub	w8, w8, w9
	str	w8, [sp, #124]
	ldr	w8, [sp, #136]
	lsl	w8, w8, #6
	str	w8, [sp, #136]
	ldr	w8, [sp, #132]
	lsl	w8, w8, #6
	str	w8, [sp, #132]
	ldr	w8, [sp, #124]
	cmp	wzr, w8
	b.ge	LBB2_1138
; %bb.1098:
	ldr	w8, [sp, #148]
	cmp	w8, #255
	b.ne	LBB2_1128
; %bb.1099:
	ldr	w8, [sp, #136]
	cbz	w8, LBB2_1127
; %bb.1100:
	ldr	w8, [sp, #160]
	ldr	w9, [sp, #156]
	str	w8, [sp, #440]
	str	w9, [sp, #436]
	ldr	w8, [sp, #440]
	str	w8, [sp, #464]
	ldr	w8, [sp, #464]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #432]
	ldr	w8, [sp, #440]
	str	w8, [sp, #460]
	ldr	w8, [sp, #460]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_1102
; %bb.1101:
	ldr	w8, [sp, #460]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_1102:                              ; %float32_is_signaling_nan.exit9
	and	w8, w8, #0x1
	str	w8, [sp, #428]
	ldr	w8, [sp, #436]
	str	w8, [sp, #456]
	ldr	w8, [sp, #456]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #424]
	ldr	w8, [sp, #436]
	str	w8, [sp, #452]
	ldr	w8, [sp, #452]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_1104
; %bb.1103:
	ldr	w8, [sp, #452]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_1104:                              ; %float32_is_signaling_nan.exit8
	and	w8, w8, #0x1
	str	w8, [sp, #420]
	ldr	w8, [sp, #440]
	orr	w8, w8, #0x400000
	str	w8, [sp, #440]
	ldr	w8, [sp, #436]
	orr	w8, w8, #0x400000
	str	w8, [sp, #436]
	ldr	w8, [sp, #428]
	ldr	w9, [sp, #420]
	orr	w8, w8, w9
	cbz	w8, LBB2_1106
; %bb.1105:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #448]
	ldr	w8, [sp, #448]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_1106:
	ldr	w8, [sp, #428]
	cbz	w8, LBB2_1113
; %bb.1107:
	ldr	w8, [sp, #420]
	cbz	w8, LBB2_1109
; %bb.1108:
	b	LBB2_1117
LBB2_1109:
	ldr	w8, [sp, #424]
	cbz	w8, LBB2_1111
; %bb.1110:
	ldr	w8, [sp, #436]
	b	LBB2_1112
LBB2_1111:
	ldr	w8, [sp, #440]
LBB2_1112:
	str	w8, [sp, #444]
	b	LBB2_1126
LBB2_1113:
	ldr	w8, [sp, #432]
	cbz	w8, LBB2_1125
; %bb.1114:
	ldr	w8, [sp, #420]
	ldr	w9, [sp, #424]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_1116
; %bb.1115:
	ldr	w8, [sp, #440]
	str	w8, [sp, #444]
	b	LBB2_1126
LBB2_1116:
	b	LBB2_1117
LBB2_1117:
	ldr	w8, [sp, #440]
	lsl	w8, w8, #1
	ldr	w9, [sp, #436]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_1119
; %bb.1118:
	ldr	w8, [sp, #436]
	str	w8, [sp, #444]
	b	LBB2_1126
LBB2_1119:
	ldr	w8, [sp, #436]
	lsl	w8, w8, #1
	ldr	w9, [sp, #440]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_1121
; %bb.1120:
	ldr	w8, [sp, #440]
	str	w8, [sp, #444]
	b	LBB2_1126
LBB2_1121:
	ldr	w8, [sp, #440]
	ldr	w9, [sp, #436]
	cmp	w8, w9
	b.hs	LBB2_1123
; %bb.1122:
	ldr	w8, [sp, #440]
	b	LBB2_1124
LBB2_1123:
	ldr	w8, [sp, #436]
LBB2_1124:
	str	w8, [sp, #444]
	b	LBB2_1126
LBB2_1125:
	ldr	w8, [sp, #436]
	str	w8, [sp, #444]
LBB2_1126:                              ; %propagateFloat32NaN.exit7
	ldr	w8, [sp, #444]
	str	w8, [sp, #164]
	b	LBB2_1253
LBB2_1127:
	ldr	w8, [sp, #160]
	str	w8, [sp, #164]
	b	LBB2_1253
LBB2_1128:
	ldr	w8, [sp, #144]
	cbnz	w8, LBB2_1130
; %bb.1129:
	ldr	w8, [sp, #124]
	sub	w8, w8, #1
	str	w8, [sp, #124]
	b	LBB2_1131
LBB2_1130:
	ldr	w8, [sp, #132]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #132]
LBB2_1131:
	ldr	w8, [sp, #132]
	ldr	w9, [sp, #124]
	str	w8, [sp, #416]
	str	w9, [sp, #412]
	add	x8, sp, #132
	str	x8, [x19, #176]
	ldr	w8, [sp, #412]
	cbnz	w8, LBB2_1133
; %bb.1132:
	ldr	w8, [sp, #416]
	str	w8, [sp, #396]
	b	LBB2_1137
LBB2_1133:
	ldr	w8, [sp, #412]
	cmp	w8, #32
	b.ge	LBB2_1135
; %bb.1134:
	ldr	w8, [sp, #416]
	ldr	w9, [sp, #412]
	lsr	w8, w8, w9
	ldr	w9, [sp, #416]
	ldr	w10, [sp, #412]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #396]
	b	LBB2_1136
LBB2_1135:
	ldr	w8, [sp, #416]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #396]
LBB2_1136:
	b	LBB2_1137
LBB2_1137:                              ; %shift32RightJamming.exit6
	ldr	w8, [sp, #396]
	ldr	x9, [x19, #176]
	str	w8, [x9]
	ldr	w8, [sp, #148]
	str	w8, [sp, #140]
	b	LBB2_1212
LBB2_1138:
	ldr	w8, [sp, #124]
	tbz	w8, #31, LBB2_1179
; %bb.1139:
	ldr	w8, [sp, #144]
	cmp	w8, #255
	b.ne	LBB2_1169
; %bb.1140:
	ldr	w8, [sp, #132]
	cbz	w8, LBB2_1168
; %bb.1141:
	ldr	w8, [sp, #160]
	ldr	w9, [sp, #156]
	str	w8, [sp, #368]
	str	w9, [sp, #364]
	ldr	w8, [sp, #368]
	str	w8, [sp, #392]
	ldr	w8, [sp, #392]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #360]
	ldr	w8, [sp, #368]
	str	w8, [sp, #388]
	ldr	w8, [sp, #388]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_1143
; %bb.1142:
	ldr	w8, [sp, #388]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_1143:                              ; %float32_is_signaling_nan.exit5
	and	w8, w8, #0x1
	str	w8, [sp, #356]
	ldr	w8, [sp, #364]
	str	w8, [sp, #384]
	ldr	w8, [sp, #384]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #352]
	ldr	w8, [sp, #364]
	str	w8, [sp, #380]
	ldr	w8, [sp, #380]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_1145
; %bb.1144:
	ldr	w8, [sp, #380]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_1145:                              ; %float32_is_signaling_nan.exit4
	and	w8, w8, #0x1
	str	w8, [sp, #348]
	ldr	w8, [sp, #368]
	orr	w8, w8, #0x400000
	str	w8, [sp, #368]
	ldr	w8, [sp, #364]
	orr	w8, w8, #0x400000
	str	w8, [sp, #364]
	ldr	w8, [sp, #356]
	ldr	w9, [sp, #348]
	orr	w8, w8, w9
	cbz	w8, LBB2_1147
; %bb.1146:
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
LBB2_1147:
	ldr	w8, [sp, #356]
	cbz	w8, LBB2_1154
; %bb.1148:
	ldr	w8, [sp, #348]
	cbz	w8, LBB2_1150
; %bb.1149:
	b	LBB2_1158
LBB2_1150:
	ldr	w8, [sp, #352]
	cbz	w8, LBB2_1152
; %bb.1151:
	ldr	w8, [sp, #364]
	b	LBB2_1153
LBB2_1152:
	ldr	w8, [sp, #368]
LBB2_1153:
	str	w8, [sp, #372]
	b	LBB2_1167
LBB2_1154:
	ldr	w8, [sp, #360]
	cbz	w8, LBB2_1166
; %bb.1155:
	ldr	w8, [sp, #348]
	ldr	w9, [sp, #352]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_1157
; %bb.1156:
	ldr	w8, [sp, #368]
	str	w8, [sp, #372]
	b	LBB2_1167
LBB2_1157:
	b	LBB2_1158
LBB2_1158:
	ldr	w8, [sp, #368]
	lsl	w8, w8, #1
	ldr	w9, [sp, #364]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_1160
; %bb.1159:
	ldr	w8, [sp, #364]
	str	w8, [sp, #372]
	b	LBB2_1167
LBB2_1160:
	ldr	w8, [sp, #364]
	lsl	w8, w8, #1
	ldr	w9, [sp, #368]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_1162
; %bb.1161:
	ldr	w8, [sp, #368]
	str	w8, [sp, #372]
	b	LBB2_1167
LBB2_1162:
	ldr	w8, [sp, #368]
	ldr	w9, [sp, #364]
	cmp	w8, w9
	b.hs	LBB2_1164
; %bb.1163:
	ldr	w8, [sp, #368]
	b	LBB2_1165
LBB2_1164:
	ldr	w8, [sp, #364]
LBB2_1165:
	str	w8, [sp, #372]
	b	LBB2_1167
LBB2_1166:
	ldr	w8, [sp, #364]
	str	w8, [sp, #372]
LBB2_1167:                              ; %propagateFloat32NaN.exit3
	ldr	w8, [sp, #372]
	str	w8, [sp, #164]
	b	LBB2_1253
LBB2_1168:
	ldr	w8, [sp, #152]
	str	w8, [sp, #344]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #340]
	str	wzr, [sp, #336]
	ldr	w8, [sp, #344]
	ldr	w9, [sp, #340]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #336]
	add	w8, w8, w9
	str	w8, [sp, #164]
	b	LBB2_1253
LBB2_1169:
	ldr	w8, [sp, #148]
	cbnz	w8, LBB2_1171
; %bb.1170:
	ldr	w8, [sp, #124]
	add	w8, w8, #1
	str	w8, [sp, #124]
	b	LBB2_1172
LBB2_1171:
	ldr	w8, [sp, #136]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #136]
LBB2_1172:
	ldr	w8, [sp, #136]
	ldr	w9, [sp, #124]
	neg	w9, w9
	str	w8, [sp, #332]
	str	w9, [sp, #328]
	add	x8, sp, #136
	str	x8, [x19, #96]
	ldr	w8, [sp, #328]
	cbnz	w8, LBB2_1174
; %bb.1173:
	ldr	w8, [sp, #332]
	str	w8, [sp, #316]
	b	LBB2_1178
LBB2_1174:
	ldr	w8, [sp, #328]
	cmp	w8, #32
	b.ge	LBB2_1176
; %bb.1175:
	ldr	w8, [sp, #332]
	ldr	w9, [sp, #328]
	lsr	w8, w8, w9
	ldr	w9, [sp, #332]
	ldr	w10, [sp, #328]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #316]
	b	LBB2_1177
LBB2_1176:
	ldr	w8, [sp, #332]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #316]
LBB2_1177:
	b	LBB2_1178
LBB2_1178:                              ; %shift32RightJamming.exit2
	ldr	w8, [sp, #316]
	ldr	x9, [x19, #96]
	str	w8, [x9]
	ldr	w8, [sp, #144]
	str	w8, [sp, #140]
	b	LBB2_1212
LBB2_1179:
	ldr	w8, [sp, #148]
	cmp	w8, #255
	b.ne	LBB2_1209
; %bb.1180:
	ldr	w8, [sp, #136]
	ldr	w9, [sp, #132]
	orr	w8, w8, w9
	cbz	w8, LBB2_1208
; %bb.1181:
	ldr	w8, [sp, #160]
	ldr	w9, [sp, #156]
	str	w8, [sp, #288]
	str	w9, [sp, #284]
	ldr	w8, [sp, #288]
	str	w8, [sp, #312]
	ldr	w8, [sp, #312]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #280]
	ldr	w8, [sp, #288]
	str	w8, [sp, #308]
	ldr	w8, [sp, #308]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_1183
; %bb.1182:
	ldr	w8, [sp, #308]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_1183:                              ; %float32_is_signaling_nan.exit1
	and	w8, w8, #0x1
	str	w8, [sp, #276]
	ldr	w8, [sp, #284]
	str	w8, [sp, #304]
	ldr	w8, [sp, #304]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #272]
	ldr	w8, [sp, #284]
	str	w8, [sp, #300]
	ldr	w8, [sp, #300]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB2_1185
; %bb.1184:
	ldr	w8, [sp, #300]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB2_1185:                              ; %float32_is_signaling_nan.exit
	and	w8, w8, #0x1
	str	w8, [sp, #268]
	ldr	w8, [sp, #288]
	orr	w8, w8, #0x400000
	str	w8, [sp, #288]
	ldr	w8, [sp, #284]
	orr	w8, w8, #0x400000
	str	w8, [sp, #284]
	ldr	w8, [sp, #276]
	ldr	w9, [sp, #268]
	orr	w8, w8, w9
	cbz	w8, LBB2_1187
; %bb.1186:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #296]
	ldr	w8, [sp, #296]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_1187:
	ldr	w8, [sp, #276]
	cbz	w8, LBB2_1194
; %bb.1188:
	ldr	w8, [sp, #268]
	cbz	w8, LBB2_1190
; %bb.1189:
	b	LBB2_1198
LBB2_1190:
	ldr	w8, [sp, #272]
	cbz	w8, LBB2_1192
; %bb.1191:
	ldr	w8, [sp, #284]
	b	LBB2_1193
LBB2_1192:
	ldr	w8, [sp, #288]
LBB2_1193:
	str	w8, [sp, #292]
	b	LBB2_1207
LBB2_1194:
	ldr	w8, [sp, #280]
	cbz	w8, LBB2_1206
; %bb.1195:
	ldr	w8, [sp, #268]
	ldr	w9, [sp, #272]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB2_1197
; %bb.1196:
	ldr	w8, [sp, #288]
	str	w8, [sp, #292]
	b	LBB2_1207
LBB2_1197:
	b	LBB2_1198
LBB2_1198:
	ldr	w8, [sp, #288]
	lsl	w8, w8, #1
	ldr	w9, [sp, #284]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_1200
; %bb.1199:
	ldr	w8, [sp, #284]
	str	w8, [sp, #292]
	b	LBB2_1207
LBB2_1200:
	ldr	w8, [sp, #284]
	lsl	w8, w8, #1
	ldr	w9, [sp, #288]
	cmp	w8, w9, lsl #1
	b.hs	LBB2_1202
; %bb.1201:
	ldr	w8, [sp, #288]
	str	w8, [sp, #292]
	b	LBB2_1207
LBB2_1202:
	ldr	w8, [sp, #288]
	ldr	w9, [sp, #284]
	cmp	w8, w9
	b.hs	LBB2_1204
; %bb.1203:
	ldr	w8, [sp, #288]
	b	LBB2_1205
LBB2_1204:
	ldr	w8, [sp, #284]
LBB2_1205:
	str	w8, [sp, #292]
	b	LBB2_1207
LBB2_1206:
	ldr	w8, [sp, #284]
	str	w8, [sp, #292]
LBB2_1207:                              ; %propagateFloat32NaN.exit
	ldr	w8, [sp, #292]
	str	w8, [sp, #164]
	b	LBB2_1253
LBB2_1208:
	ldr	w8, [sp, #160]
	str	w8, [sp, #164]
	b	LBB2_1253
LBB2_1209:
	ldr	w8, [sp, #148]
	cbnz	w8, LBB2_1211
; %bb.1210:
	ldr	w8, [sp, #152]
	ldr	w9, [sp, #136]
	ldr	w10, [sp, #132]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #264]
	str	wzr, [sp, #260]
	str	w9, [sp, #256]
	ldr	w8, [sp, #264]
	ldr	w9, [sp, #260]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #256]
	add	w8, w8, w9
	str	w8, [sp, #164]
	b	LBB2_1253
LBB2_1211:
	ldr	w8, [sp, #136]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #132]
	add	w8, w8, w9
	str	w8, [sp, #128]
	ldr	w8, [sp, #148]
	str	w8, [sp, #140]
	b	LBB2_1215
LBB2_1212:
	ldr	w8, [sp, #136]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #136]
	ldr	w8, [sp, #136]
	ldr	w9, [sp, #132]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #128]
	ldr	w8, [sp, #140]
	sub	w8, w8, #1
	str	w8, [sp, #140]
	ldr	w8, [sp, #128]
	tbz	w8, #31, LBB2_1214
; %bb.1213:
	ldr	w8, [sp, #136]
	ldr	w9, [sp, #132]
	add	w8, w8, w9
	str	w8, [sp, #128]
	ldr	w8, [sp, #140]
	add	w8, w8, #1
	str	w8, [sp, #140]
LBB2_1214:
	b	LBB2_1215
LBB2_1215:
	ldr	w8, [sp, #152]
	ldr	w9, [sp, #140]
	ldr	w10, [sp, #128]
	str	w8, [sp, #196]
	str	w9, [sp, #192]
	str	w10, [sp, #188]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #184]
	ldr	w8, [sp, #184]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #180]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #176]
	ldr	w8, [sp, #180]
	cbnz	w8, LBB2_1227
; %bb.1216:
	ldr	w8, [sp, #184]
	cmp	w8, #1
	b.ne	LBB2_1218
; %bb.1217:
	str	wzr, [sp, #176]
	b	LBB2_1226
LBB2_1218:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #176]
	ldr	w8, [sp, #196]
	cbz	w8, LBB2_1222
; %bb.1219:
	ldr	w8, [sp, #184]
	cmp	w8, #3
	b.ne	LBB2_1221
; %bb.1220:
	str	wzr, [sp, #176]
LBB2_1221:
	b	LBB2_1225
LBB2_1222:
	ldr	w8, [sp, #184]
	cmp	w8, #2
	b.ne	LBB2_1224
; %bb.1223:
	str	wzr, [sp, #176]
LBB2_1224:
	b	LBB2_1225
LBB2_1225:
	b	LBB2_1226
LBB2_1226:
	b	LBB2_1227
LBB2_1227:
	ldr	w8, [sp, #188]
	and	w8, w8, #0x7f
	str	w8, [sp, #172]
	ldr	w8, [sp, #192]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB2_1247
; %bb.1228:
	ldr	w8, [sp, #192]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB2_1231
; %bb.1229:
	ldr	w8, [sp, #192]
	cmp	w8, #253
	b.ne	LBB2_1232
; %bb.1230:
	ldr	w8, [sp, #188]
	ldr	w9, [sp, #176]
	add	w8, w8, w9
	tbz	w8, #31, LBB2_1232
LBB2_1231:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #252]
	ldr	w8, [sp, #252]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #196]
	str	w8, [sp, #248]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #244]
	str	wzr, [sp, #240]
	ldr	w8, [sp, #248]
	ldr	w9, [sp, #244]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #240]
	add	w8, w8, w9
	ldr	w9, [sp, #176]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #200]
	b	LBB2_1252
LBB2_1232:
	ldr	w8, [sp, #192]
	tbz	w8, #31, LBB2_1246
; %bb.1233:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB2_1236
; %bb.1234:
	ldr	w9, [sp, #192]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB2_1236
; %bb.1235:
	ldr	w8, [sp, #188]
	ldr	w9, [sp, #176]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB2_1236:
	and	w8, w8, #0x1
	str	w8, [sp, #168]
	ldr	w8, [sp, #188]
	ldr	w9, [sp, #192]
	neg	w9, w9
	str	w8, [sp, #236]
	str	w9, [sp, #232]
	add	x8, sp, #188
	str	x8, [x19]
	ldr	w8, [sp, #232]
	cbnz	w8, LBB2_1238
; %bb.1237:
	ldr	w8, [sp, #236]
	str	w8, [sp, #220]
	b	LBB2_1242
LBB2_1238:
	ldr	w8, [sp, #232]
	cmp	w8, #32
	b.ge	LBB2_1240
; %bb.1239:
	ldr	w8, [sp, #236]
	ldr	w9, [sp, #232]
	lsr	w8, w8, w9
	ldr	w9, [sp, #236]
	ldr	w10, [sp, #232]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #220]
	b	LBB2_1241
LBB2_1240:
	ldr	w8, [sp, #236]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #220]
LBB2_1241:
	b	LBB2_1242
LBB2_1242:                              ; %shift32RightJamming.exit
	ldr	w8, [sp, #220]
	ldr	x9, [x19]
	str	w8, [x9]
	str	wzr, [sp, #192]
	ldr	w8, [sp, #188]
	and	w8, w8, #0x7f
	str	w8, [sp, #172]
	ldr	w8, [sp, #168]
	cbz	w8, LBB2_1245
; %bb.1243:
	ldr	w8, [sp, #172]
	cbz	w8, LBB2_1245
; %bb.1244:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #216]
	ldr	w8, [sp, #216]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_1245:
	b	LBB2_1246
LBB2_1246:
	b	LBB2_1247
LBB2_1247:
	ldr	w8, [sp, #172]
	cbz	w8, LBB2_1249
; %bb.1248:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB2_1249:
	ldr	w8, [sp, #188]
	ldr	w9, [sp, #176]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #188]
	ldr	w8, [sp, #172]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #180]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #188]
	and	w8, w9, w8
	str	w8, [sp, #188]
	ldr	w8, [sp, #188]
	cbnz	w8, LBB2_1251
; %bb.1250:
	str	wzr, [sp, #192]
LBB2_1251:
	ldr	w8, [sp, #196]
	ldr	w9, [sp, #192]
	ldr	w10, [sp, #188]
	str	w8, [sp, #212]
	str	w9, [sp, #208]
	str	w10, [sp, #204]
	ldr	w8, [sp, #212]
	ldr	w9, [sp, #208]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #204]
	add	w8, w8, w9
	str	w8, [sp, #200]
LBB2_1252:                              ; %roundAndPackFloat32.exit
	ldr	w8, [sp, #200]
	str	w8, [sp, #164]
LBB2_1253:                              ; %addFloat32Sigs.exit
	ldr	w8, [sp, #164]
	str	w8, [sp, #120]
LBB2_1254:                              ; %float32_sub.exit
	ldr	w8, [sp, #120]
	fmov	s0, w8
	str	s0, [sp, #4]
	ldr	s0, [sp, #4]
	fmov	w8, s0
	str	w8, [sp, #68]
	str	wzr, [sp, #64]
	ldr	w8, [sp, #68]
	str	w8, [sp, #100]
	ldr	w8, [sp, #100]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	cmp	w8, #255
	b.ne	LBB2_1256
; %bb.1255:
	ldr	w8, [sp, #68]
	str	w8, [sp, #96]
	ldr	w8, [sp, #96]
	and	w8, w8, #0x7fffff
	cbnz	w8, LBB2_1258
LBB2_1256:
	ldr	w8, [sp, #64]
	str	w8, [sp, #92]
	ldr	w8, [sp, #92]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	cmp	w8, #255
	b.ne	LBB2_1259
; %bb.1257:
	ldr	w8, [sp, #64]
	str	w8, [sp, #88]
	ldr	w8, [sp, #88]
	and	w8, w8, #0x7fffff
	cbz	w8, LBB2_1259
LBB2_1258:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #84]
	ldr	w8, [sp, #84]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	str	wzr, [sp, #72]
	b	LBB2_1266
LBB2_1259:
	ldr	w8, [sp, #68]
	str	w8, [sp, #80]
	ldr	w8, [sp, #80]
	lsr	w8, w8, #31
	str	w8, [sp, #60]
	ldr	w8, [sp, #64]
	str	w8, [sp, #76]
	ldr	w8, [sp, #76]
	lsr	w8, w8, #31
	str	w8, [sp, #56]
	ldr	w8, [sp, #60]
	ldr	w9, [sp, #56]
	cmp	w8, w9
	b.eq	LBB2_1263
; %bb.1260:
	ldr	w9, [sp, #60]
	mov	w8, #0                          ; =0x0
	cbz	w9, LBB2_1262
; %bb.1261:
	ldr	w8, [sp, #68]
	ldr	w9, [sp, #64]
	orr	w8, w8, w9
	lsl	w8, w8, #1
	cmp	w8, #0
	cset	w8, ne
LBB2_1262:
	and	w8, w8, #0x1
	str	w8, [sp, #72]
	b	LBB2_1266
LBB2_1263:
	ldr	w8, [sp, #68]
	ldr	w9, [sp, #64]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.eq	LBB2_1265
; %bb.1264:
	ldr	w8, [sp, #60]
	ldr	w9, [sp, #68]
	ldr	w10, [sp, #64]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	eor	w8, w8, w9
	cmp	w8, #0
	cset	w8, ne
LBB2_1265:
	and	w8, w8, #0x1
	str	w8, [sp, #72]
LBB2_1266:                              ; %float32_lt.exit
	ldr	w8, [sp, #72]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_intersectRaySphere@PAGE
	add	x13, x13, l_arm_lite_block_table_intersectRaySphere@PAGEOFF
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
	tbz	w8, #0, LBB2_1268
Ltmp0:                                  ; Block address taken
; %bb.1267:
	strb	wzr, [sp, #55]
	adrp	x8, l_arm_lite_block_table_intersectRaySphere@PAGE
	add	x8, x8, l_arm_lite_block_table_intersectRaySphere@PAGEOFF
	mov	w12, #3                         ; =0x3
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB2_1269
Ltmp1:                                  ; Block address taken
LBB2_1268:
	mov	w8, #1                          ; =0x1
	strb	w8, [sp, #55]
	adrp	x8, l_arm_lite_block_table_intersectRaySphere@PAGE
	add	x8, x8, l_arm_lite_block_table_intersectRaySphere@PAGEOFF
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
LBB2_1269:
	ldrb	w8, [sp, #55]
	sxtb	w0, w8
	add	sp, sp, #3856
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #384
	stp	x20, x19, [sp, #352]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #368]            ; 16-byte Folded Spill
	add	x29, sp, #368
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	add	x19, sp, #136
	str	wzr, [sp, #72]
	str	w0, [sp, #68]
	str	x1, [sp, #56]
	fmov	s0, #20.00000000
	str	s0, [sp, #40]
	fmov	s0, #20.00000000
	str	s0, [sp, #44]
	fmov	s0, #20.00000000
	str	s0, [sp, #48]
	fmov	s0, #10.00000000
	str	s0, [sp, #52]
	str	wzr, [sp, #28]
	str	wzr, [sp, #32]
	fmov	s0, #1.00000000
	str	s0, [sp, #36]
	str	wzr, [sp, #24]
	str	wzr, [sp, #8]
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
Ltmp3:                                  ; Block address taken
LBB3_1:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_52 Depth 2
	ldr	w8, [sp, #8]
	cmp	w8, #40
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #11                        ; =0xb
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
	tbz	w8, #0, LBB3_109
Ltmp4:                                  ; Block address taken
; %bb.2:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [sp, #8]
	str	w8, [x19, #80]
	ldr	w8, [x19, #80]
	cbnz	w8, LBB3_4
; %bb.3:                                ;   in Loop: Header=BB3_1 Depth=1
	str	wzr, [x19, #84]
	b	LBB3_51
LBB3_4:                                 ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #80]
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	b.ne	LBB3_6
; %bb.5:                                ;   in Loop: Header=BB3_1 Depth=1
	mov	w8, #1                          ; =0x1
	str	w8, [x19, #212]
	mov	w8, #158                        ; =0x9e
	str	w8, [x19, #208]
	str	wzr, [x19, #204]
	ldr	w8, [x19, #212]
	ldr	w9, [x19, #208]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [x19, #204]
	add	w8, w8, w9
	str	w8, [x19, #84]
	b	LBB3_51
LBB3_6:                                 ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #80]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [x19, #76]
	ldr	w8, [x19, #76]
	ldr	w9, [x19, #76]
	cbz	w9, LBB3_8
; %bb.7:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w9, [x19, #80]
	neg	w9, w9
	b	LBB3_9
LBB3_8:                                 ;   in Loop: Header=BB3_1 Depth=1
	ldr	w9, [x19, #80]
LBB3_9:                                 ;   in Loop: Header=BB3_1 Depth=1
	str	w8, [x19, #100]
	mov	w8, #156                        ; =0x9c
	str	w8, [x19, #96]
	str	w9, [x19, #92]
	ldr	w8, [x19, #92]
	str	w8, [x19, #200]
	str	wzr, [x19, #196]
	ldr	w8, [x19, #200]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB3_11
; %bb.10:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #196]
	add	w8, w8, #16
	str	w8, [x19, #196]
	ldr	w8, [x19, #200]
	lsl	w8, w8, #16
	str	w8, [x19, #200]
LBB3_11:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #200]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB3_13
; %bb.12:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #196]
	add	w8, w8, #8
	str	w8, [x19, #196]
	ldr	w8, [x19, #200]
	lsl	w8, w8, #8
	str	w8, [x19, #200]
LBB3_13:                                ; %countLeadingZeros32.exit4
                                        ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #200]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [x19, #196]
	add	w8, w9, w8
	str	w8, [x19, #196]
	ldr	w8, [x19, #196]
	sub	w8, w8, #1
	str	w8, [x19, #88]
	ldr	w8, [x19, #100]
	ldr	w9, [x19, #96]
	ldr	w10, [x19, #88]
	sub	w9, w9, w10
	ldr	w10, [x19, #92]
	ldr	w11, [x19, #88]
	lsl	w10, w10, w11
	str	w8, [x19, #132]
	str	w9, [x19, #128]
	str	w10, [x19, #124]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [x19, #120]
	ldr	w8, [x19, #120]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [x19, #116]
	mov	w8, #64                         ; =0x40
	str	w8, [x19, #112]
	ldr	w8, [x19, #116]
	cbnz	w8, LBB3_25
; %bb.14:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #120]
	cmp	w8, #1
	b.ne	LBB3_16
; %bb.15:                               ;   in Loop: Header=BB3_1 Depth=1
	str	wzr, [x19, #112]
	b	LBB3_24
LBB3_16:                                ;   in Loop: Header=BB3_1 Depth=1
	mov	w8, #127                        ; =0x7f
	str	w8, [x19, #112]
	ldr	w8, [x19, #132]
	cbz	w8, LBB3_20
; %bb.17:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #120]
	cmp	w8, #3
	b.ne	LBB3_19
; %bb.18:                               ;   in Loop: Header=BB3_1 Depth=1
	str	wzr, [x19, #112]
LBB3_19:                                ;   in Loop: Header=BB3_1 Depth=1
	b	LBB3_23
LBB3_20:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #120]
	cmp	w8, #2
	b.ne	LBB3_22
; %bb.21:                               ;   in Loop: Header=BB3_1 Depth=1
	str	wzr, [x19, #112]
LBB3_22:                                ;   in Loop: Header=BB3_1 Depth=1
	b	LBB3_23
LBB3_23:                                ;   in Loop: Header=BB3_1 Depth=1
	b	LBB3_24
LBB3_24:                                ;   in Loop: Header=BB3_1 Depth=1
	b	LBB3_25
LBB3_25:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #124]
	and	w8, w8, #0x7f
	str	w8, [x19, #108]
	ldr	w8, [x19, #128]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB3_45
; %bb.26:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #128]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB3_29
; %bb.27:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #128]
	cmp	w8, #253
	b.ne	LBB3_30
; %bb.28:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #124]
	ldr	w9, [x19, #112]
	add	w8, w8, w9
	tbz	w8, #31, LBB3_30
LBB3_29:                                ;   in Loop: Header=BB3_1 Depth=1
	mov	w8, #5                          ; =0x5
	str	w8, [x19, #192]
	ldr	w8, [x19, #192]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [x19, #132]
	str	w8, [x19, #188]
	mov	w8, #255                        ; =0xff
	str	w8, [x19, #184]
	str	wzr, [x19, #180]
	ldr	w8, [x19, #188]
	ldr	w9, [x19, #184]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [x19, #180]
	add	w8, w8, w9
	ldr	w9, [x19, #112]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [x19, #136]
	b	LBB3_50
LBB3_30:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #128]
	tbz	w8, #31, LBB3_44
; %bb.31:                               ;   in Loop: Header=BB3_1 Depth=1
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB3_34
; %bb.32:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w9, [x19, #128]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB3_34
; %bb.33:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #124]
	ldr	w9, [x19, #112]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB3_34:                                ;   in Loop: Header=BB3_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [x19, #104]
	ldr	w8, [x19, #124]
	ldr	w9, [x19, #128]
	neg	w9, w9
	str	w8, [x19, #176]
	str	w9, [x19, #172]
	sub	x8, x29, #108
	str	x8, [x19, #160]
	ldr	w8, [x19, #172]
	cbnz	w8, LBB3_36
; %bb.35:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #176]
	str	w8, [x19, #156]
	b	LBB3_40
LBB3_36:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #172]
	cmp	w8, #32
	b.ge	LBB3_38
; %bb.37:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #176]
	ldr	w9, [x19, #172]
	lsr	w8, w8, w9
	ldr	w9, [x19, #176]
	ldr	w10, [x19, #172]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [x19, #156]
	b	LBB3_39
LBB3_38:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #176]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [x19, #156]
LBB3_39:                                ;   in Loop: Header=BB3_1 Depth=1
	b	LBB3_40
LBB3_40:                                ; %shift32RightJamming.exit3
                                        ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #156]
	ldr	x9, [x19, #160]
	str	w8, [x9]
	str	wzr, [x19, #128]
	ldr	w8, [x19, #124]
	and	w8, w8, #0x7f
	str	w8, [x19, #108]
	ldr	w8, [x19, #104]
	cbz	w8, LBB3_43
; %bb.41:                               ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #108]
	cbz	w8, LBB3_43
; %bb.42:                               ;   in Loop: Header=BB3_1 Depth=1
	mov	w8, #2                          ; =0x2
	str	w8, [x19, #152]
	ldr	w8, [x19, #152]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB3_43:                                ;   in Loop: Header=BB3_1 Depth=1
	b	LBB3_44
LBB3_44:                                ;   in Loop: Header=BB3_1 Depth=1
	b	LBB3_45
LBB3_45:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #108]
	cbz	w8, LBB3_47
; %bb.46:                               ;   in Loop: Header=BB3_1 Depth=1
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB3_47:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #124]
	ldr	w9, [x19, #112]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [x19, #124]
	ldr	w8, [x19, #108]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [x19, #116]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [x19, #124]
	and	w8, w9, w8
	str	w8, [x19, #124]
	ldr	w8, [x19, #124]
	cbnz	w8, LBB3_49
; %bb.48:                               ;   in Loop: Header=BB3_1 Depth=1
	str	wzr, [x19, #128]
LBB3_49:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #132]
	ldr	w9, [x19, #128]
	ldr	w10, [x19, #124]
	str	w8, [x19, #148]
	str	w9, [x19, #144]
	str	w10, [x19, #140]
	ldr	w8, [x19, #148]
	ldr	w9, [x19, #144]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [x19, #140]
	add	w8, w8, w9
	str	w8, [x19, #136]
LBB3_50:                                ; %roundAndPackFloat32.exit2
                                        ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #136]
	str	w8, [x19, #84]
LBB3_51:                                ; %int32_to_float32.exit1
                                        ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [x19, #84]
	fmov	s0, w8
	str	s0, [sp, #20]
	str	wzr, [sp, #12]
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
Ltmp5:                                  ; Block address taken
LBB3_52:                                ;   Parent Loop BB3_1 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	w8, [sp, #12]
	cmp	w8, #40
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #9                         ; =0x9
	mov	w15, #4                         ; =0x4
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
	tbz	w8, #0, LBB3_107
Ltmp6:                                  ; Block address taken
; %bb.53:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #12]
	str	w8, [sp, #80]
	ldr	w8, [sp, #80]
	cbnz	w8, LBB3_55
; %bb.54:                               ;   in Loop: Header=BB3_52 Depth=2
	str	wzr, [sp, #84]
	b	LBB3_102
LBB3_55:                                ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #80]
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	b.ne	LBB3_57
; %bb.56:                               ;   in Loop: Header=BB3_52 Depth=2
	mov	w8, #1                          ; =0x1
	str	w8, [x19, #72]
	mov	w8, #158                        ; =0x9e
	str	w8, [x19, #68]
	str	wzr, [x19, #64]
	ldr	w8, [x19, #72]
	ldr	w9, [x19, #68]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [x19, #64]
	add	w8, w8, w9
	str	w8, [sp, #84]
	b	LBB3_102
LBB3_57:                                ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #80]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #76]
	ldr	w8, [sp, #76]
	ldr	w9, [sp, #76]
	cbz	w9, LBB3_59
; %bb.58:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w9, [sp, #80]
	neg	w9, w9
	b	LBB3_60
LBB3_59:                                ;   in Loop: Header=BB3_52 Depth=2
	ldr	w9, [sp, #80]
LBB3_60:                                ;   in Loop: Header=BB3_52 Depth=2
	str	w8, [sp, #100]
	mov	w8, #156                        ; =0x9c
	str	w8, [sp, #96]
	str	w9, [sp, #92]
	ldr	w8, [sp, #92]
	str	w8, [x19, #60]
	str	wzr, [x19, #56]
	ldr	w8, [x19, #60]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB3_62
; %bb.61:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [x19, #56]
	add	w8, w8, #16
	str	w8, [x19, #56]
	ldr	w8, [x19, #60]
	lsl	w8, w8, #16
	str	w8, [x19, #60]
LBB3_62:                                ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [x19, #60]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB3_64
; %bb.63:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [x19, #56]
	add	w8, w8, #8
	str	w8, [x19, #56]
	ldr	w8, [x19, #60]
	lsl	w8, w8, #8
	str	w8, [x19, #60]
LBB3_64:                                ; %countLeadingZeros32.exit
                                        ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [x19, #60]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [x19, #56]
	add	w8, w9, w8
	str	w8, [x19, #56]
	ldr	w8, [x19, #56]
	sub	w8, w8, #1
	str	w8, [sp, #88]
	ldr	w8, [sp, #100]
	ldr	w9, [sp, #96]
	ldr	w10, [sp, #88]
	sub	w9, w9, w10
	ldr	w10, [sp, #92]
	ldr	w11, [sp, #88]
	lsl	w10, w10, w11
	str	w8, [sp, #132]
	str	w9, [sp, #128]
	str	w10, [sp, #124]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #120]
	ldr	w8, [sp, #120]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #116]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #112]
	ldr	w8, [sp, #116]
	cbnz	w8, LBB3_76
; %bb.65:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #120]
	cmp	w8, #1
	b.ne	LBB3_67
; %bb.66:                               ;   in Loop: Header=BB3_52 Depth=2
	str	wzr, [sp, #112]
	b	LBB3_75
LBB3_67:                                ;   in Loop: Header=BB3_52 Depth=2
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #112]
	ldr	w8, [sp, #132]
	cbz	w8, LBB3_71
; %bb.68:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #120]
	cmp	w8, #3
	b.ne	LBB3_70
; %bb.69:                               ;   in Loop: Header=BB3_52 Depth=2
	str	wzr, [sp, #112]
LBB3_70:                                ;   in Loop: Header=BB3_52 Depth=2
	b	LBB3_74
LBB3_71:                                ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #120]
	cmp	w8, #2
	b.ne	LBB3_73
; %bb.72:                               ;   in Loop: Header=BB3_52 Depth=2
	str	wzr, [sp, #112]
LBB3_73:                                ;   in Loop: Header=BB3_52 Depth=2
	b	LBB3_74
LBB3_74:                                ;   in Loop: Header=BB3_52 Depth=2
	b	LBB3_75
LBB3_75:                                ;   in Loop: Header=BB3_52 Depth=2
	b	LBB3_76
LBB3_76:                                ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #124]
	and	w8, w8, #0x7f
	str	w8, [sp, #108]
	ldr	w8, [sp, #128]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB3_96
; %bb.77:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #128]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB3_80
; %bb.78:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #128]
	cmp	w8, #253
	b.ne	LBB3_81
; %bb.79:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #124]
	ldr	w9, [sp, #112]
	add	w8, w8, w9
	tbz	w8, #31, LBB3_81
LBB3_80:                                ;   in Loop: Header=BB3_52 Depth=2
	mov	w8, #5                          ; =0x5
	str	w8, [x19, #52]
	ldr	w8, [x19, #52]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #132]
	str	w8, [x19, #48]
	mov	w8, #255                        ; =0xff
	str	w8, [x19, #44]
	str	wzr, [x19, #40]
	ldr	w8, [x19, #48]
	ldr	w9, [x19, #44]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [x19, #40]
	add	w8, w8, w9
	ldr	w9, [sp, #112]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [x19]
	b	LBB3_101
LBB3_81:                                ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #128]
	tbz	w8, #31, LBB3_95
; %bb.82:                               ;   in Loop: Header=BB3_52 Depth=2
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB3_85
; %bb.83:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w9, [sp, #128]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB3_85
; %bb.84:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #124]
	ldr	w9, [sp, #112]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB3_85:                                ;   in Loop: Header=BB3_52 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #104]
	ldr	w8, [sp, #124]
	ldr	w9, [sp, #128]
	neg	w9, w9
	str	w8, [x19, #36]
	str	w9, [x19, #32]
	add	x8, sp, #124
	str	x8, [x19, #24]
	ldr	w8, [x19, #32]
	cbnz	w8, LBB3_87
; %bb.86:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [x19, #36]
	str	w8, [x19, #20]
	b	LBB3_91
LBB3_87:                                ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [x19, #32]
	cmp	w8, #32
	b.ge	LBB3_89
; %bb.88:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [x19, #36]
	ldr	w9, [x19, #32]
	lsr	w8, w8, w9
	ldr	w9, [x19, #36]
	ldr	w10, [x19, #32]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [x19, #20]
	b	LBB3_90
LBB3_89:                                ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [x19, #36]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [x19, #20]
LBB3_90:                                ;   in Loop: Header=BB3_52 Depth=2
	b	LBB3_91
LBB3_91:                                ; %shift32RightJamming.exit
                                        ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [x19, #20]
	ldr	x9, [x19, #24]
	str	w8, [x9]
	str	wzr, [sp, #128]
	ldr	w8, [sp, #124]
	and	w8, w8, #0x7f
	str	w8, [sp, #108]
	ldr	w8, [sp, #104]
	cbz	w8, LBB3_94
; %bb.92:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #108]
	cbz	w8, LBB3_94
; %bb.93:                               ;   in Loop: Header=BB3_52 Depth=2
	mov	w8, #2                          ; =0x2
	str	w8, [x19, #16]
	ldr	w8, [x19, #16]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB3_94:                                ;   in Loop: Header=BB3_52 Depth=2
	b	LBB3_95
LBB3_95:                                ;   in Loop: Header=BB3_52 Depth=2
	b	LBB3_96
LBB3_96:                                ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #108]
	cbz	w8, LBB3_98
; %bb.97:                               ;   in Loop: Header=BB3_52 Depth=2
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB3_98:                                ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #124]
	ldr	w9, [sp, #112]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #124]
	ldr	w8, [sp, #108]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #116]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #124]
	and	w8, w9, w8
	str	w8, [sp, #124]
	ldr	w8, [sp, #124]
	cbnz	w8, LBB3_100
; %bb.99:                               ;   in Loop: Header=BB3_52 Depth=2
	str	wzr, [sp, #128]
LBB3_100:                               ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #132]
	ldr	w9, [sp, #128]
	ldr	w10, [sp, #124]
	str	w8, [x19, #12]
	str	w9, [x19, #8]
	str	w10, [x19, #4]
	ldr	w8, [x19, #12]
	ldr	w9, [x19, #8]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [x19, #4]
	add	w8, w8, w9
	str	w8, [x19]
LBB3_101:                               ; %roundAndPackFloat32.exit
                                        ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [x19]
	str	w8, [sp, #84]
LBB3_102:                               ; %int32_to_float32.exit
                                        ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #84]
	fmov	s0, w8
	str	s0, [sp, #16]
	add	x0, sp, #16
	add	x1, sp, #40
	bl	_intersectRaySphere
	strb	w0, [sp, #7]
	ldrb	w8, [sp, #7]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #6                         ; =0x6
	mov	w15, #5                         ; =0x5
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
	tbz	w8, #0, LBB3_104
Ltmp7:                                  ; Block address taken
; %bb.103:                              ;   in Loop: Header=BB3_52 Depth=2
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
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
	b	LBB3_105
Ltmp8:                                  ; Block address taken
LBB3_104:                               ;   in Loop: Header=BB3_52 Depth=2
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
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
Ltmp9:                                  ; Block address taken
LBB3_105:                               ;   in Loop: Header=BB3_52 Depth=2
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
Ltmp10:                                 ; Block address taken
; %bb.106:                              ;   in Loop: Header=BB3_52 Depth=2
	ldr	w8, [sp, #12]
	add	w8, w8, #1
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
	b	LBB3_52
Ltmp11:                                 ; Block address taken
LBB3_107:                               ;   in Loop: Header=BB3_1 Depth=1
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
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
Ltmp12:                                 ; Block address taken
; %bb.108:                              ;   in Loop: Header=BB3_1 Depth=1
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
	b	LBB3_1
Ltmp13:                                 ; Block address taken
LBB3_109:
	ldr	w0, [sp, #72]
	ldp	x29, x30, [sp, #368]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #352]            ; 16-byte Folded Reload
	add	sp, sp, #384
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"++"

l_.str.1:                               ; @.str.1
	.asciz	"--"

l_.str.2:                               ; @.str.2
	.asciz	"\n"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @arm_lite_block_table_vectorSub
l_arm_lite_block_table_vectorSub:
	.quad	_vectorSub

	.p2align	3, 0x0                          ; @arm_lite_block_table_vectorDot
l_arm_lite_block_table_vectorDot:
	.quad	_vectorDot

	.p2align	4, 0x0                          ; @arm_lite_block_table_intersectRaySphere
l_arm_lite_block_table_intersectRaySphere:
	.quad	_intersectRaySphere
	.quad	Ltmp0
	.quad	Ltmp1
	.quad	Ltmp2

	.p2align	4, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main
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
