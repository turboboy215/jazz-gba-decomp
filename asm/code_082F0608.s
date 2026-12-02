	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F0608
	.thumb_func
sub_082F0608:
	push {r4, r5, r6, lr}
	adds r4, r0, #0
	adds r6, r1, #0
	lsls r3, r3, #24
	cmp r3, #0
	beq .L082F0622
	ldrh r1, [r4, #32]
	movs r3, #32
	ldrsh r0, [r4, r3]
	cmp r0, #0
	ble .L082F0622
	subs r0, r1, #1
	b .L082F065A
.L082F0622:
	adds r0, r4, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #1
	bne .L082F0638
	ldr r5, [pc, #4]
	ldr r0, [r4, #52]
	ldr r1, [r5, #52]
	b .L082F063E
	movs r5, #12
	lsls r0, r0, #12
.L082F0638:
	ldr r5, [pc, #36]
	ldr r0, [r5, #52]
	ldr r1, [r4, #52]
.L082F063E:
	subs r0, r0, r1
	lsls r1, r6, #8
	cmp r0, r1
	bge .L082F0664
	lsls r2, r2, #8
	ldr r3, [r4, #56]
	subs r0, r3, r2
	ldr r1, [r5, #56]
	cmp r1, r0
	ble .L082F0664
	adds r0, r3, r2
	cmp r1, r0
	bge .L082F0664
	movs r0, #180
.L082F065A:
	strh r0, [r4, #32]
	movs r0, #1
	b .L082F0666
	movs r5, #12
	lsls r0, r0, #12
.L082F0664:
	movs r0, #0
.L082F0666:
	pop {r4, r5, r6}
	pop {r1}
	bx r1

	.thumb
	.align 1, 0
	.global sub_082F066C
	.thumb_func
sub_082F066C:
	push {r4, r5, r6, lr}
	adds r5, r0, #0
	adds r0, #86
	ldrb r1, [r0, #0]
	ldrb r0, [r0, #0]
	lsls r0, r0, #24
	asrs r0, r0, #24
	cmp r0, #0
	ble .L082F0736
	movs r0, #7
	ands r0, r1
	cmp r0, #5
	ble .L082F0692
	adds r0, r5, #0
	adds r0, #100
	movs r1, #14
	bl sub_0800075C
	b .L082F072A
.L082F0692:
	adds r4, r5, #0
	adds r4, #100
	ldr r1, [pc, #24]
	adds r0, r4, #0
	bl sub_0800075C
	ldr r0, [pc, #20]
	ldr r0, [r0, #0]
	cmp r0, #20
	beq .L082F06D4
	cmp r0, #20
	bhi .L082F06B8
	cmp r0, #7
	beq .L082F06BE
	b .L082F06F6
	.2byte 0xffff @ .raw
	movs r0, r0
	subs r7, #12
	lsls r0, r0, #12
.L082F06B8:
	cmp r0, #22
	beq .L082F06D4
	b .L082F06F6
.L082F06BE:
	adds r0, r5, #0
	adds r0, #228
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F06DE
	adds r0, r4, #0
	movs r1, #1
	movs r2, #5
	bl sub_0800073C
	b .L082F072A
.L082F06D4:
	adds r0, r5, #0
	adds r0, #228
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F06EA
.L082F06DE:
	adds r0, r4, #0
	movs r1, #1
	movs r2, #6
	bl sub_0800073C
	b .L082F072A
.L082F06EA:
	adds r0, r4, #0
	movs r1, #1
	movs r2, #7
	bl sub_0800073C
	b .L082F072A
.L082F06F6:
	adds r6, r5, #0
	adds r6, #228
	ldrb r0, [r6, #0]
	cmp r0, #0
	bne .L082F070A
	adds r0, r4, #0
	movs r1, #1
	movs r2, #3
	bl sub_0800073C
.L082F070A:
	ldrb r0, [r6, #0]
	cmp r0, #1
	bne .L082F071A
	adds r0, r4, #0
	movs r1, #1
	movs r2, #4
	bl sub_0800073C
.L082F071A:
	ldrb r6, [r6, #0]
	cmp r6, #2
	bne .L082F072A
	adds r0, r4, #0
	movs r1, #1
	movs r2, #5
	bl sub_0800073C
.L082F072A:
	adds r1, r5, #0
	adds r1, #86
	ldrb r0, [r1, #0]
	subs r0, #1
	strb r0, [r1, #0]
	b .L082F07CE
.L082F0736:
	adds r4, r5, #0
	adds r4, #100
	ldr r1, [pc, #24]
	adds r0, r4, #0
	bl sub_0800075C
	ldr r0, [pc, #20]
	ldr r0, [r0, #0]
	cmp r0, #20
	beq .L082F0778
	cmp r0, #20
	bhi .L082F075C
	cmp r0, #7
	beq .L082F0762
	b .L082F079A
	.2byte 0xffff @ .raw
	movs r0, r0
	subs r7, #12
	lsls r0, r0, #12
.L082F075C:
	cmp r0, #22
	beq .L082F0778
	b .L082F079A
.L082F0762:
	adds r0, r5, #0
	adds r0, #228
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F0782
	adds r0, r4, #0
	movs r1, #1
	movs r2, #5
	bl sub_0800073C
	b .L082F07CE
.L082F0778:
	adds r0, r5, #0
	adds r0, #228
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F078E
.L082F0782:
	adds r0, r4, #0
	movs r1, #1
	movs r2, #6
	bl sub_0800073C
	b .L082F07CE
.L082F078E:
	adds r0, r4, #0
	movs r1, #1
	movs r2, #7
	bl sub_0800073C
	b .L082F07CE
.L082F079A:
	adds r6, r5, #0
	adds r6, #228
	ldrb r0, [r6, #0]
	cmp r0, #0
	bne .L082F07AE
	adds r0, r4, #0
	movs r1, #1
	movs r2, #3
	bl sub_0800073C
.L082F07AE:
	ldrb r1, [r6, #0]
	cmp r1, #1
	bne .L082F07BE
	adds r0, r4, #0
	movs r1, #1
	movs r2, #4
	bl sub_0800073C
.L082F07BE:
	ldrb r6, [r6, #0]
	cmp r6, #2
	bne .L082F07CE
	adds r0, r4, #0
	movs r1, #1
	movs r2, #5
	bl sub_0800073C
.L082F07CE:
	adds r0, r5, #0
	adds r0, #230
	ldrb r0, [r0, #0]
	cmp r0, #1
	bne .L082F0864
	adds r1, r5, #0
	adds r1, #86
	movs r0, #0
	ldrsb r0, [r1, r0]
	cmp r0, #0
	bne .L082F07E8
	movs r0, #7
	strb r0, [r1, #0]
.L082F07E8:
	movs r2, #0
	movs r0, #180
	strh r0, [r5, #32]
	adds r0, r5, #0
	adds r0, #232
	ldr r0, [r0, #0]
	cmp r0, #2
	bne .L082F0802
	ldrh r0, [r5, #36]
	subs r0, #96
	strh r0, [r5, #36]
	lsls r0, r0, #16
	b .L082F0814
.L082F0802:
	ldrh r1, [r5, #36]
	movs r3, #36
	ldrsh r0, [r5, r3]
	cmp r0, #0
	ble .L082F0810
	subs r0, r1, #3
	strh r0, [r5, #36]
.L082F0810:
	movs r1, #36
	ldrsh r0, [r5, r1]
.L082F0814:
	cmp r0, #0
	bge .L082F081A
	strh r2, [r5, #36]
.L082F081A:
	ldr r0, [pc, #16]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	bge .L082F0830
	adds r1, r5, #0
	adds r1, #48
	movs r0, #1
	b .L082F0836
	movs r5, #12
	lsls r0, r0, #12
.L082F0830:
	adds r1, r5, #0
	adds r1, #48
	movs r0, #0
.L082F0836:
	strb r0, [r1, #0]
	adds r0, r5, #0
	adds r0, #236
	adds r1, r5, #0
	adds r1, #90
	ldrh r2, [r1, #0]
	ldrh r0, [r0, #0]
	subs r0, r2, r0
	strh r0, [r1, #0]
	adds r0, r5, #0
	bl sub_08306E28
	movs r0, #53
	bl sub_0831683C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F0860
	movs r0, #53
	bl sub_083189D0
.L082F0860:
	movs r0, #1
	b .L082F0866
.L082F0864:
	movs r0, #0
.L082F0866:
	pop {r4, r5, r6}
	pop {r1}
	bx r1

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
