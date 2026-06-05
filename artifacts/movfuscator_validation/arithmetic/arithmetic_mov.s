	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	wzr, [x29, #-4]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-8]
	stur	wzr, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	add	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	add	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	stur	wzr, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	add	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	add	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	mov	w8, #-2147483648                ; =0x80000000
	stur	w8, [x29, #-8]
	mov	w8, #-2147483648                ; =0x80000000
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	add	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	mov	w8, #2147483647                 ; =0x7fffffff
	stur	w8, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	add	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	mov	w8, #2147483647                 ; =0x7fffffff
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	add	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-8]
	stur	wzr, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	sub	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	sub	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	stur	wzr, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	sub	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	sub	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	adrp	x0, l_.str.4@PAGE
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-8]
	stur	wzr, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	mul	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	stur	wzr, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	mul	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	mul	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	mul	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	mul	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	mul	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-8]
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	mul	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	mov	w8, #2                          ; =0x2
	stur	w8, [x29, #-8]
	mov	w8, #3                          ; =0x3
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	mul	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	mov	w8, #-2                         ; =0xfffffffe
	stur	w8, [x29, #-8]
	mov	w8, #3                          ; =0x3
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	mul	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	mov	w8, #2                          ; =0x2
	stur	w8, [x29, #-8]
	mov	w8, #-3                         ; =0xfffffffd
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	mul	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	mov	w8, #-2                         ; =0xfffffffe
	stur	w8, [x29, #-8]
	mov	w8, #-3                         ; =0xfffffffd
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	mul	w8, w8, w9
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	adrp	x0, l_.str.6@PAGE
	add	x0, x0, l_.str.6@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-8]
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #100                        ; =0x64
	stur	w8, [x29, #-8]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #-100                       ; =0xffffff9c
	stur	w8, [x29, #-8]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #-100                       ; =0xffffff9c
	stur	w8, [x29, #-8]
	mov	w8, #-10                        ; =0xfffffff6
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #99                         ; =0x63
	stur	w8, [x29, #-8]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #-99                        ; =0xffffff9d
	stur	w8, [x29, #-8]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #99                         ; =0x63
	stur	w8, [x29, #-8]
	mov	w8, #-10                        ; =0xfffffff6
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #-99                        ; =0xffffff9d
	stur	w8, [x29, #-8]
	mov	w8, #-10                        ; =0xfffffff6
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	adrp	x0, l_.str.8@PAGE
	add	x0, x0, l_.str.8@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-8]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-8]
	mov	w8, #-1                         ; =0xffffffff
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #100                        ; =0x64
	stur	w8, [x29, #-8]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #-100                       ; =0xffffff9c
	stur	w8, [x29, #-8]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #-100                       ; =0xffffff9c
	stur	w8, [x29, #-8]
	mov	w8, #-10                        ; =0xfffffff6
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #99                         ; =0x63
	stur	w8, [x29, #-8]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #-99                        ; =0xffffff9d
	stur	w8, [x29, #-8]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #99                         ; =0x63
	stur	w8, [x29, #-8]
	mov	w8, #-10                        ; =0xfffffff6
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #-99                        ; =0xffffff9d
	stur	w8, [x29, #-8]
	mov	w8, #-10                        ; =0xfffffff6
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #-2147483648                ; =0x80000000
	stur	w8, [x29, #-8]
	mov	w8, #2                          ; =0x2
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.10@PAGE
	add	x0, x0, l_.str.10@PAGEOFF
	bl	_printf
	mov	w8, #-2147483648                ; =0x80000000
	stur	w8, [x29, #-8]
	mov	w8, #-2147483648                ; =0x80000000
	stur	w8, [x29, #-12]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	ldur	w10, [x29, #-16]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.10@PAGE
	add	x0, x0, l_.str.10@PAGEOFF
	bl	_printf
	adrp	x0, l_.str.11@PAGE
	add	x0, x0, l_.str.11@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-20]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-20]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #100                        ; =0x64
	stur	w8, [x29, #-20]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #99                         ; =0x63
	stur	w8, [x29, #-20]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w8, #-2147483648                ; =0x80000000
	stur	w8, [x29, #-20]
	mov	w8, #2                          ; =0x2
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.12@PAGE
	add	x0, x0, l_.str.12@PAGEOFF
	bl	_printf
	mov	w8, #-2147483648                ; =0x80000000
	stur	w8, [x29, #-20]
	mov	w8, #-2147483648                ; =0x80000000
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.12@PAGE
	add	x0, x0, l_.str.12@PAGEOFF
	bl	_printf
	adrp	x0, l_.str.13@PAGE
	add	x0, x0, l_.str.13@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-20]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-20]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #100                        ; =0x64
	stur	w8, [x29, #-20]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #99                         ; =0x63
	stur	w8, [x29, #-20]
	mov	w8, #10                         ; =0xa
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	mov	w8, #-2147483648                ; =0x80000000
	stur	w8, [x29, #-20]
	mov	w8, #2                          ; =0x2
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.10@PAGE
	add	x0, x0, l_.str.10@PAGEOFF
	bl	_printf
	mov	w8, #-2147483648                ; =0x80000000
	stur	w8, [x29, #-20]
	mov	w8, #-2147483648                ; =0x80000000
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	udiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	ldur	w10, [x29, #-28]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.10@PAGE
	add	x0, x0, l_.str.10@PAGEOFF
	bl	_printf
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"\naddition\n"

l_.str.1:                               ; @.str.1
	.asciz	"%d + %d = %d\n"

l_.str.2:                               ; @.str.2
	.asciz	"\nsubtraction\n"

l_.str.3:                               ; @.str.3
	.asciz	"%d - %d = %d\n"

l_.str.4:                               ; @.str.4
	.asciz	"\nmultiplication\n"

l_.str.5:                               ; @.str.5
	.asciz	"%d * %d = %d\n"

l_.str.6:                               ; @.str.6
	.asciz	"\ndivision\n"

l_.str.7:                               ; @.str.7
	.asciz	"%d / %d = %d\n"

l_.str.8:                               ; @.str.8
	.asciz	"\nmodulo\n"

l_.str.9:                               ; @.str.9
	.asciz	"%d %% %d = %d\n"

l_.str.10:                              ; @.str.10
	.asciz	"%08x %% %08x = %08x\n"

l_.str.11:                              ; @.str.11
	.asciz	"\ndivision (unsigned)\n"

l_.str.12:                              ; @.str.12
	.asciz	"%08x / %08x = %08x\n"

l_.str.13:                              ; @.str.13
	.asciz	"\nmodulo (unsigned)\n"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main

.subsections_via_symbols
