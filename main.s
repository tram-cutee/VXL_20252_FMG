	.cpu arm7tdmi
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 6
	.eabi_attribute 34, 0
	.eabi_attribute 18, 4
	.file	"main.c"
	.text
	.global	MAX_VALUE
	.section	.rodata
	.align	2
	.type	MAX_VALUE, %object
	.size	MAX_VALUE, 4
MAX_VALUE:
	.word	100
	.global	global_initialized
	.data
	.align	2
	.type	global_initialized, %object
	.size	global_initialized, 4
global_initialized:
	.word	42
	.global	arr
	.align	2
	.type	arr, %object
	.size	arr, 20
arr:
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.global	arr_var
	.bss
	.align	2
	.type	arr_var, %object
	.size	arr_var, 4
arr_var:
	.space	4
	.global	pt
	.data
	.align	2
	.type	pt, %object
	.size	pt, 8
pt:
	.word	3
	.word	7
	.text
	.align	2
	.global	add
	.arch armv4t
	.syntax unified
	.arm
	.fpu softvfp
	.type	add, %function
add:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	str	fp, [sp, #-4]!
	add	fp, sp, #0
	sub	sp, sp, #12
	str	r0, [fp, #-8]
	str	r1, [fp, #-12]
	ldr	r2, [fp, #-8]
	ldr	r3, [fp, #-12]
	add	r3, r2, r3
	mov	r0, r3
	add	sp, fp, #0
	@ sp needed
	ldr	fp, [sp], #4
	bx	lr
	.size	add, .-add
	.align	2
	.global	main
	.syntax unified
	.arm
	.fpu softvfp
	.type	main, %function
main:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{fp, lr}
	add	fp, sp, #4
	sub	sp, sp, #24
	mov	r3, #10
	str	r3, [fp, #-8]
	ldr	r3, [fp, #-8]
	cmp	r3, #5
	ble	.L4
	ldr	r3, [fp, #-8]
	add	r3, r3, #1
	str	r3, [fp, #-8]
	b	.L5
.L4:
	ldr	r3, [fp, #-8]
	sub	r3, r3, #1
	str	r3, [fp, #-8]
.L5:
	ldr	r3, [fp, #-8]
	cmp	r3, #0
	beq	.L6
	ldr	r3, [fp, #-8]
	cmp	r3, #1
	beq	.L7
	b	.L15
.L6:
	mov	r3, #100
	str	r3, [fp, #-8]
	b	.L9
.L7:
	mov	r3, #200
	str	r3, [fp, #-8]
	b	.L9
.L15:
	mov	r3, #300
	str	r3, [fp, #-8]
	nop
.L9:
	mov	r3, #0
	str	r3, [fp, #-12]
	b	.L10
.L11:
	ldr	r2, .L16
	ldr	r3, [fp, #-12]
	ldr	r2, [r2, r3, lsl #2]
	ldr	r3, [fp, #-12]
	add	r3, r2, r3
	ldr	r2, .L16+4
	str	r3, [r2]
	ldr	r3, [fp, #-12]
	add	r3, r3, #1
	str	r3, [fp, #-12]
.L10:
	ldr	r3, [fp, #-12]
	cmp	r3, #4
	ble	.L11
	mov	r3, #0
	str	r3, [fp, #-28]
	mov	r3, #0
	str	r3, [fp, #-16]
	b	.L12
.L13:
	ldr	r3, [fp, #-16]
	add	r3, r3, #1
	str	r3, [fp, #-16]
	ldr	r2, [fp, #-28]
	ldr	r3, [fp, #-16]
	add	r3, r2, r3
	str	r3, [fp, #-28]
.L12:
	ldr	r3, [fp, #-16]
	cmp	r3, #2
	ble	.L13
	ldr	r3, .L16+8
	ldr	r3, [r3]
	mov	r1, r3
	ldr	r0, [fp, #-8]
	bl	add
	str	r0, [fp, #-20]
	ldr	r0, [fp, #-20]
	bl	helper_function
	str	r0, [fp, #-24]
	ldr	r3, [fp, #-24]
	mov	r0, r3
	sub	sp, fp, #4
	@ sp needed
	pop	{fp, lr}
	bx	lr
.L17:
	.align	2
.L16:
	.word	arr
	.word	arr_var
	.word	static_local.0
	.size	main, .-main
	.data
	.align	2
	.type	static_local.0, %object
	.size	static_local.0, 4
static_local.0:
	.word	5
	.ident	"GCC: (15:10.3-2021.07-4) 10.3.1 20210621 (release)"
