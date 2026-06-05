	.section	__TEXT,__text,regular,pure_instructions
	.globl	_rc_crc32                       ; -- Begin function rc_crc32
	.p2align	2
_rc_crc32:                              ; @rc_crc32
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	str	w0, [sp, #60]
	str	x1, [sp, #48]
	str	x2, [sp, #40]
	adrp	x8, _rc_crc32.have_table@PAGE
	add	x8, x8, _rc_crc32.have_table@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_rc_crc32@PAGE
	add	x13, x13, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w14, #13                        ; =0xd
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
	tbz	w8, #0, LBB0_13
Ltmp1:                                  ; Block address taken
; %bb.1:
	str	wzr, [sp, #28]
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w12, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp2:                                  ; Block address taken
LBB0_2:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_4 Depth 2
	ldr	w8, [sp, #28]
	cmp	w8, #256
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_rc_crc32@PAGE
	add	x13, x13, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w14, #12                        ; =0xc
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
	tbz	w8, #0, LBB0_12
Ltmp3:                                  ; Block address taken
; %bb.3:                                ;   in Loop: Header=BB0_2 Depth=1
	ldr	w8, [sp, #28]
	str	w8, [sp, #36]
	str	wzr, [sp, #24]
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w12, #4                         ; =0x4
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp4:                                  ; Block address taken
LBB0_4:                                 ;   Parent Loop BB0_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	w8, [sp, #24]
	cmp	w8, #8
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_rc_crc32@PAGE
	add	x13, x13, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w14, #10                        ; =0xa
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
	tbz	w8, #0, LBB0_10
Ltmp5:                                  ; Block address taken
; %bb.5:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	w8, [sp, #36]
	and	w8, w8, #0x1
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_rc_crc32@PAGE
	add	x13, x13, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w14, #7                         ; =0x7
	mov	w15, #6                         ; =0x6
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
	tbz	w8, #0, LBB0_7
Ltmp6:                                  ; Block address taken
; %bb.6:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	w8, [sp, #36]
	lsr	w8, w8, #1
	str	w8, [sp, #36]
	ldr	w8, [sp, #36]
	mov	w9, #33568                      ; =0x8320
	movk	w9, #60856, lsl #16
	eor	w8, w8, w9
	str	w8, [sp, #36]
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w12, #8                         ; =0x8
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_8
Ltmp7:                                  ; Block address taken
LBB0_7:                                 ;   in Loop: Header=BB0_4 Depth=2
	ldr	w8, [sp, #36]
	lsr	w8, w8, #1
	str	w8, [sp, #36]
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w12, #8                         ; =0x8
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp8:                                  ; Block address taken
LBB0_8:                                 ;   in Loop: Header=BB0_4 Depth=2
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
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
; %bb.9:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	w8, [sp, #24]
	add	w8, w8, #1
	str	w8, [sp, #24]
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w12, #4                         ; =0x4
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_4
Ltmp10:                                 ; Block address taken
LBB0_10:                                ;   in Loop: Header=BB0_2 Depth=1
	ldr	w8, [sp, #36]
	ldrsw	x9, [sp, #28]
	adrp	x10, _rc_crc32.table@PAGE
	add	x10, x10, _rc_crc32.table@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	str	w8, [x9]
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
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
; %bb.11:                               ;   in Loop: Header=BB0_2 Depth=1
	ldr	w8, [sp, #28]
	add	w8, w8, #1
	str	w8, [sp, #28]
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w12, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_2
Ltmp12:                                 ; Block address taken
LBB0_12:
	mov	w8, #1                          ; =0x1
	adrp	x9, _rc_crc32.have_table@PAGE
	add	x9, x9, _rc_crc32.have_table@PAGEOFF
	str	w8, [x9]
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w12, #13                        ; =0xd
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp13:                                 ; Block address taken
LBB0_13:
	ldr	w8, [sp, #60]
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	str	w8, [sp, #60]
	ldr	x8, [sp, #48]
	ldr	x9, [sp, #40]
	add	x8, x8, x9
	str	x8, [sp, #8]
	ldr	x8, [sp, #48]
	str	x8, [sp, #16]
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w12, #14                        ; =0xe
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp14:                                 ; Block address taken
LBB0_14:                                ; =>This Inner Loop Header: Depth=1
	ldr	x8, [sp, #16]
	ldr	x9, [sp, #8]
	cmp	x8, x9
	cset	w8, lo
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_rc_crc32@PAGE
	add	x13, x13, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w14, #17                        ; =0x11
	mov	w15, #15                        ; =0xf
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
	tbz	w8, #0, LBB0_17
Ltmp15:                                 ; Block address taken
; %bb.15:                               ;   in Loop: Header=BB0_14 Depth=1
	ldr	x8, [sp, #16]
	ldrb	w8, [x8]
	strb	w8, [sp, #35]
	ldr	w8, [sp, #60]
	lsr	w8, w8, #8
	ldr	w9, [sp, #60]
	and	w9, w9, #0xff
	ldrb	w10, [sp, #35]
	eor	w9, w9, w10
	ubfx	x9, x9, #0, #32
	adrp	x10, _rc_crc32.table@PAGE
	add	x10, x10, _rc_crc32.table@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	eor	w8, w8, w9
	str	w8, [sp, #60]
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w12, #16                        ; =0x10
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp16:                                 ; Block address taken
; %bb.16:                               ;   in Loop: Header=BB0_14 Depth=1
	ldr	x8, [sp, #16]
	add	x8, x8, #1
	str	x8, [sp, #16]
	adrp	x8, l_arm_lite_block_table_rc_crc32@PAGE
	add	x8, x8, l_arm_lite_block_table_rc_crc32@PAGEOFF
	mov	w12, #14                        ; =0xe
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_14
Ltmp17:                                 ; Block address taken
LBB0_17:
	ldr	w8, [sp, #60]
	mov	w9, #-1                         ; =0xffffffff
	eor	w0, w8, w9
	add	sp, sp, #64
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	stur	wzr, [x29, #-20]
	adrp	x8, l_.str@PAGE
	add	x8, x8, l_.str@PAGEOFF
	str	x8, [sp, #16]
	ldr	x19, [sp, #16]
	ldr	x0, [sp, #16]
	bl	_strlen
	mov	x2, x0
	mov	w0, #0                          ; =0x0
	mov	x1, x19
	bl	_rc_crc32
                                        ; kill: def $w0 killed $w0 def $x0
	str	x0, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #64
	ret
	.cfi_endproc
                                        ; -- End function
.zerofill __DATA,__bss,_rc_crc32.table,1024,2 ; @rc_crc32.table
.zerofill __DATA,__bss,_rc_crc32.have_table,4,2 ; @rc_crc32.have_table
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"The quick brown fox jumps over the lazy dog"

l_.str.1:                               ; @.str.1
	.asciz	"%X\n"

	.section	__DATA,__data
	.p2align	4, 0x0                          ; @arm_lite_block_table_rc_crc32
l_arm_lite_block_table_rc_crc32:
	.quad	_rc_crc32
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

	.p2align	3, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main

.subsections_via_symbols
