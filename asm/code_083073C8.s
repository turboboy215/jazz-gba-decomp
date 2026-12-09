	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_083073C8
	.thumb_func
sub_083073C8:
	push {lr}
	adds r2, r0, #0
	ldrb r0, [r2, #5]
	cmp r0, #3
	bne .L083073E0
	adds r1, r2, #0
	adds r1, #200
	ldr r0, [pc, #4]
	b .L083073EA
	movs r0, r0
	strb r1, [r4, #19]
	lsrs r0, r6, #32
.L083073E0:
	cmp r0, #17
	bne .L083073F4
	adds r1, r2, #0
	adds r1, #200
	ldr r0, [pc, #12]
.L083073EA:
	str r0, [r1, #0]
	adds r0, r2, #0
	adds r0, #100
	bl sub_080006AC
.L083073F4:
	pop {r0}
	bx r0
	.4byte 0x0830779D
