	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08309D6C
	.thumb_func
sub_08309D6C:
	push {r4, r5, lr}
	adds r4, r0, #0
	movs r3, #0
	ldr r0, [pc, #40]
	movs r5, #1
	adds r2, r0, #0
	adds r2, #224
	adds r1, r0, #0
.L08309D7C:
	ldrb r0, [r1, #1]
	cmp r0, #0
	beq .L08309D8A
	ldrh r0, [r2, #0]
	cmp r0, r4
	bne .L08309D8A
	strb r5, [r1, #4]
.L08309D8A:
	adds r2, #248
	adds r1, #248
	adds r3, #1
	cmp r3, #16
	bne .L08309D7C
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x02004C80
