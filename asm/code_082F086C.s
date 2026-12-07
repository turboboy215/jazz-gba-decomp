	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F086C
	.thumb_func
sub_082F086C:
	movs r1, #0
	adds r0, #90
	movs r2, #0
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bgt .L082F087A
	movs r1, #1
.L082F087A:
	adds r0, r1, #0
	bx lr
	.2byte 0x0000
