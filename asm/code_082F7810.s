	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F7810
	.thumb_func
sub_082F7810:
	push {r4, r5, r6, lr}
	adds r4, r0, #0
	adds r5, r4, #0
	adds r5, #40
	adds r0, r5, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F782C
	adds r0, r4, #0
	bl sub_082F4B78
	b .L082F78C8
.L082F782C:
	ldr r0, [r4, #20]
	ldr r1, [r4, #28]
	adds r0, r0, r1
	str r0, [r4, #20]
	ldr r0, [r4, #24]
	ldr r1, [r4, #32]
	adds r0, r0, r1
	str r0, [r4, #24]
	subs r1, #2
	str r1, [r4, #32]
	adds r0, r5, #0
	bl sub_08000794
	cmp r0, #11
	bne .L082F7854
	adds r0, r5, #0
	bl sub_08000798
	cmp r0, #0
	beq .L082F786C
.L082F7854:
	ldrb r0, [r4, #14]
	cmp r0, #0
	bne .L082F7864
	ldr r0, [r4, #28]
	cmp r0, #0
	ble .L082F786E
	subs r0, #4
	b .L082F786C
.L082F7864:
	ldr r0, [r4, #28]
	cmp r0, #0
	bge .L082F786E
	adds r0, #4
.L082F786C:
	str r0, [r4, #28]
.L082F786E:
	adds r6, r4, #0
	adds r6, #40
	adds r0, r6, #0
	bl sub_08000794
	cmp r0, #10
	bhi .L082F78C8
	ldr r5, [pc, #80]
	ldrb r0, [r5, #1]
	cmp r0, #0
	beq .L082F78C8
	adds r0, r4, #0
	adds r1, r5, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F78C8
	adds r3, r5, #0
	adds r3, #87
	ldrb r1, [r3, #0]
	cmp r1, #2
	bhi .L082F78C8
	movs r0, #40
	strb r0, [r4, #16]
	adds r2, r4, #0
	adds r2, #148
	str r5, [r2, #0]
	adds r0, r1, #1
	strb r0, [r3, #0]
	adds r1, r4, #0
	adds r1, #140
	ldr r0, [pc, #36]
	str r0, [r1, #0]
	ldr r0, [r2, #0]
	ldr r0, [r0, #52]
	asrs r0, r0, #8
	strh r0, [r4, #6]
	ldr r0, [r2, #0]
	ldr r0, [r0, #56]
	asrs r0, r0, #8
	strh r0, [r4, #8]
	adds r0, r6, #0
	bl sub_080006AC
.L082F78C8:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x0300250C
	.4byte 0x082F78D9
