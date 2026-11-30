	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EC254
	.thumb_func
sub_082EC254:
	adds r3, r0, #0
	ldrb r2, [r3, #7]
	strb r1, [r3, #7]
	subs r0, r1, #1
	cmp r0, #14
	bls .L082EC262
	b .L082EC352
.L082EC262:
	lsls r0, r0, #2
	ldr r1, [pc, #4]
	adds r0, r0, r1
	ldr r0, [r0, #0]
	mov pc, r0
	str r0, [r7, #60]
	lsrs r5, r7, #32
	adds r0, r3, #0
	adds r0, #200
	ldr r1, [pc, #8]
	str r1, [r0, #0]
	movs r0, #240
	strh r0, [r3, #26]
	b .L082EC352
	movs r0, r0
	stmia r5!, {r0, r3, r4}
	lsrs r6, r5, #32
	adds r1, r3, #0
	adds r1, #200
	ldr r0, [pc, #4]
	str r0, [r1, #0]
	b .L082EC352
	movs r0, r0
	stmia r7!, {r0, r2, r3, r4, r5, r6}
	lsrs r6, r5, #32
	ldr r0, [pc, #20]
	adds r0, #90
	movs r1, #0
	ldrsh r0, [r0, r1]
	cmp r0, #0
	beq .L082EC2E0
	movs r2, #0
	strh r2, [r3, #10]
	adds r1, r3, #0
	adds r1, #200
	ldr r0, [pc, #4]
	b .L082EC33A
	movs r5, #12
	lsls r0, r0, #12
	ldmia r1!, {r0, r2, r5}
	lsrs r6, r5, #32
	ldr r0, [pc, #20]
	adds r0, #90
	movs r1, #0
	ldrsh r0, [r0, r1]
	cmp r0, #0
	beq .L082EC2E0
	movs r2, #0
	strh r2, [r3, #10]
	adds r1, r3, #0
	adds r1, #200
	ldr r0, [pc, #4]
	b .L082EC33A
	movs r5, #12
	lsls r0, r0, #12
	ldmia r2, {r0, r2, r3}
	lsrs r6, r5, #32
	ldr r0, [pc, #12]
	adds r0, #90
	movs r1, #0
	ldrsh r0, [r0, r1]
	cmp r0, #0
	bne .L082EC2E8
.L082EC2E0:
	strb r2, [r3, #7]
	b .L082EC352
	movs r5, #12
	lsls r0, r0, #12
.L082EC2E8:
	movs r2, #0
	strh r2, [r3, #10]
	adds r1, r3, #0
	adds r1, #200
	ldr r0, [pc, #0]
	b .L082EC33A
	ldmia r2, {r0, r2, r4, r5, r6, r7}
	lsrs r6, r5, #32
	adds r0, r3, #0
	adds r0, #200
	ldr r1, [pc, #8]
	str r1, [r0, #0]
	movs r0, #0
	strh r0, [r3, #28]
	b .L082EC352
	movs r0, r0
	ldmia r3!, {r0, r2, r4, r6, r7}
	lsrs r6, r5, #32
	movs r0, #0
	strh r0, [r3, #10]
	adds r1, r3, #0
	adds r1, #200
	ldr r0, [pc, #4]
	str r0, [r1, #0]
	b .L082EC352
	movs r0, r0
	ldmia r4, {r0, r2, r4, r5, r6}
	lsrs r6, r5, #32
	adds r1, r3, #0
	adds r1, #200
	ldr r0, [pc, #4]
	str r0, [r1, #0]
	b .L082EC352
	movs r0, r0
	ldmia r7, {r0, r2, r3, r4, r7}
	lsrs r6, r5, #32
	movs r2, #0
	strh r2, [r3, #10]
	adds r1, r3, #0
	adds r1, #200
	ldr r0, [pc, #4]
.L082EC33A:
	str r0, [r1, #0]
	strh r2, [r3, #28]
	b .L082EC352
	ldmia r0, {r0, r2, r4, r6}
	lsrs r6, r5, #32
	movs r2, #0
	strh r2, [r3, #10]
	adds r1, r3, #0
	adds r1, #200
	ldr r0, [pc, #4]
	str r0, [r1, #0]
	str r2, [r3, #68]
.L082EC352:
	bx lr
	.4byte 0x082ECDB9
