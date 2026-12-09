	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08309C98
	.thumb_func
sub_08309C98:
	movs r1, #0
	ldr r0, [pc, #16]
	movs r2, #0
	adds r0, #1
.L08309CA0:
	strb r2, [r0, #0]
	adds r0, #248
	adds r1, #1
	cmp r1, #15
	bls .L08309CA0
	bx lr
	.4byte 0x02004C80

	.thumb
	.align 1, 0
	.global sub_08309CB0
	.thumb_func
sub_08309CB0:
	adds r3, r0, #0
	movs r2, #0
	ldr r1, [pc, #12]
.L08309CB6:
	ldrb r0, [r1, #1]
	cmp r0, #0
	bne .L08309CC8
	str r1, [r3, #0]
	movs r0, #1
	b .L08309CD2
	movs r0, r0
	ldr r4, [pc, #512]
	lsls r0, r0, #8
.L08309CC8:
	adds r1, #248
	adds r2, #1
	cmp r2, #15
	bls .L08309CB6
	movs r0, #0
.L08309CD2:
	bx lr
