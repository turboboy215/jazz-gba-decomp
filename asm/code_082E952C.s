	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082E952C
	.thumb_func
sub_082E952C:
	push {r4, r5, lr}
	adds r4, r0, #0
	adds r0, #86
	ldrb r1, [r0, #0]
	ldrb r0, [r0, #0]
	lsls r0, r0, #24
	asrs r0, r0, #24
	cmp r0, #0
	ble .L082E956C
	movs r0, #7
	ands r0, r1
	cmp r0, #5
	ble .L082E9552
	adds r0, r4, #0
	adds r0, #100
	movs r1, #14
	bl sub_0800075C
	b .L082E955C
.L082E9552:
	adds r0, r4, #0
	adds r0, #100
	ldr r1, [pc, #16]
	bl sub_0800075C
.L082E955C:
	adds r1, r4, #0
	adds r1, #86
	ldrb r0, [r1, #0]
	subs r0, #1
	strb r0, [r1, #0]
	b .L082E9576
	.2byte 0xffff @ .raw
	movs r0, r0
.L082E956C:
	adds r0, r4, #0
	adds r0, #100
	ldr r1, [pc, #72]
	bl sub_0800075C
.L082E9576:
	adds r0, r4, #0
	adds r0, #230
	ldrb r0, [r0, #0]
	cmp r0, #1
	bne .L082E9604
	ldrb r0, [r4, #7]
	cmp r0, #5
	bne .L082E958E
	adds r0, r4, #0
	movs r1, #6
	bl sub_082E9620
.L082E958E:
	adds r0, r4, #0
	adds r0, #232
	ldr r0, [r0, #0]
	cmp r0, #10
	bne .L082E95C0
	adds r3, r4, #0
	adds r3, #236
	adds r0, r4, #0
	adds r0, #90
	ldrh r2, [r3, #0]
	lsrs r1, r2, #1
	ldrh r5, [r0, #0]
	subs r2, r5, r1
	strh r2, [r0, #0]
	adds r1, r0, #0
	ldrb r0, [r4, #7]
	cmp r0, #7
	bne .L082E95DE
	ldrh r3, [r3, #0]
	lsrs r0, r3, #1
	subs r0, r2, r0
	b .L082E95DC
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
.L082E95C0:
	adds r3, r4, #0
	adds r3, #236
	adds r0, r4, #0
	adds r0, #90
	ldrh r1, [r0, #0]
	ldrh r5, [r3, #0]
	subs r2, r1, r5
	strh r2, [r0, #0]
	adds r1, r0, #0
	ldrb r0, [r4, #7]
	cmp r0, #7
	bne .L082E95DE
	ldrh r3, [r3, #0]
	subs r0, r2, r3
.L082E95DC:
	strh r0, [r1, #0]
.L082E95DE:
	movs r2, #0
	ldrsh r0, [r1, r2]
	cmp r0, #0
	bgt .L082E95EA
	movs r0, #0
	strh r0, [r1, #0]
.L082E95EA:
	adds r1, r4, #0
	adds r1, #86
	movs r0, #0
	ldrsb r0, [r1, r0]
	cmp r0, #0
	bne .L082E95FA
	movs r0, #7
	strb r0, [r1, #0]
.L082E95FA:
	adds r0, r4, #0
	bl sub_08306E28
	movs r0, #1
	b .L082E9606
.L082E9604:
	movs r0, #0
.L082E9606:
	pop {r4, r5}
	pop {r1}
	bx r1
