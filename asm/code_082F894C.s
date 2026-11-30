	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F894C
	.thumb_func
sub_082F894C:
	push {r4, r5, r6, r7, lr}
	sub sp, #12
	adds r4, r0, #0
	movs r1, #6
	ldrsh r0, [r4, r1]
	cmp r0, #0
	beq .L082F89E2
	adds r6, r4, #0
	adds r6, #144
	ldr r0, [r6, #0]
	ldr r0, [r0, #16]
	ldr r7, [pc, #76]
	adds r1, r7, #0
	movs r2, #1
	bl sub_08000D04
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F89F4
	adds r0, r7, #0
	adds r0, #46
	ldrb r5, [r0, #0]
	cmp r5, #1
	bne .L082F89F4
	ldr r0, [r6, #0]
	ldr r0, [r0, #16]
	ldr r1, [r7, #52]
	ldr r0, [r0, #52]
	cmp r1, r0
	bge .L082F89BC
	ldr r1, [pc, #40]
	ldr r0, [pc, #44]
	ldrb r0, [r0, #0]
	lsls r0, r0, #1
	adds r0, r0, r1
	ldrh r2, [r0, #0]
	movs r0, #75
	str r0, [sp, #0]
	add r0, sp, #4
	strb r5, [r0, #0]
	add r0, sp, #8
	strb r5, [r0, #0]
	adds r0, r7, #0
	movs r1, #1
	movs r3, #0
	bl sub_08306DD4
	strb r5, [r4, #14]
	b .L082F89E2
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
	str r0, [r2, #104]
	lsrs r5, r7, #32
	strb r6, [r4, #21]
	lsls r0, r0, #8
.L082F89BC:
	ldr r1, [pc, #44]
	ldr r0, [pc, #48]
	ldrb r0, [r0, #0]
	lsls r0, r0, #1
	adds r0, r0, r1
	ldrh r2, [r0, #0]
	movs r0, #75
	str r0, [sp, #0]
	add r0, sp, #4
	strb r5, [r0, #0]
	add r0, sp, #8
	strb r5, [r0, #0]
	adds r0, r7, #0
	movs r1, #1
	movs r3, #1
	bl sub_08306DD4
	movs r0, #0
	strb r0, [r4, #14]
.L082F89E2:
	adds r0, r4, #0
	bl sub_082F4B78
	b .L082F89FA
	movs r0, r0
	str r0, [r2, #104]
	lsrs r5, r7, #32
	strb r6, [r4, #21]
	lsls r0, r0, #8
.L082F89F4:
	ldrh r0, [r4, #6]
	subs r0, #1
	strh r0, [r4, #6]
.L082F89FA:
	add sp, #12
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082F8A04
	.thumb_func
sub_082F8A04:
	movs r2, #0
	ldr r1, [pc, #20]
	ldr r0, [pc, #20]
.L082F8A0A:
	str r1, [r0, #96]
	str r0, [r1, #16]
	adds r1, #24
	adds r0, #248
	adds r2, #1
	cmp r2, #8
	bne .L082F8A0A
	bx lr
	.2byte 0x0000
	.4byte 0x02004BC0
	.4byte 0x02004400

	.thumb
	.align 1, 0
	.global sub_082F8A24
	.thumb_func
sub_082F8A24:
	push {r4, lr}
	sub sp, #4
	adds r4, r0, #0
	cmp r1, #27
	bls .L082F8A30
	b .L082F8DDC
.L082F8A30:
	lsls r0, r1, #2
	ldr r1, [pc, #8]
	adds r0, r0, r1
	ldr r0, [r0, #0]
	mov pc, r0
	movs r0, r0
	str r0, [r3, #104]
	lsrs r5, r7, #32
	ldr r1, [r4, #96]
	movs r0, #0
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #10
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldr r4, [pc, #420]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #1
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #11
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldr r6, [pc, #580]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #2
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #12
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldr r7, [pc, #548]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #3
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #13
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	str r5, [r4, r1]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #4
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #14
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	strh r5, [r2, r2]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #5
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #15
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	strb r1, [r7, r4]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #6
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #16
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldrsb r5, [r0, r3]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #7
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #17
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldrsb r5, [r4, r6]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #8
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #18
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldrh r5, [r3, r0]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #9
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #19
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldrsh r5, [r1, r6]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #10
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #20
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldrb r5, [r6, r0]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #11
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #21
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	str r1, [r2, #44]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #12
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #22
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	str r1, [r1, #76]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #13
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #23
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	str r1, [r1, #92]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #14
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #24
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	str r1, [r2, #124]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #15
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #25
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldr r5, [r4, #48]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #16
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #26
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldr r1, [r4, #80]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #17
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #27
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	strb r5, [r2, #0]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #18
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #28
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	strb r1, [r6, #3]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #19
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #29
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	strb r5, [r6, #14]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #20
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #30
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	strb r5, [r3, #22]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #21
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #31
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	strb r5, [r2, #29]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #22
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #32
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldrb r5, [r5, #8]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #27
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #37
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	ldrb r1, [r4, #24]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #23
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #33
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	strh r5, [r6, #10]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #24
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #8]
	ldr r1, [pc, #12]
	str r1, [sp, #0]
	movs r1, #34
	b .L082F8D94
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	strh r1, [r2, #44]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #25
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #28]
	ldr r1, [pc, #32]
	str r1, [sp, #0]
	movs r1, #35
.L082F8D94:
	adds r2, r3, #0
	bl sub_082FB9A8
	ldr r0, [r4, #96]
	movs r1, #0
	str r1, [sp, #0]
	movs r2, #1
	movs r3, #0
	bl sub_082FB9BC
	b .L082F8DDC
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	strh r5, [r1, #28]
	lsrs r7, r5, #32
	ldr r1, [r4, #96]
	movs r0, #26
	adds r2, r4, #0
	bl sub_082FB978
	ldr r0, [r4, #96]
	ldr r3, [pc, #32]
	ldr r1, [pc, #36]
	str r1, [sp, #0]
	movs r1, #36
	adds r2, r3, #0
	bl sub_082FB9A8
	ldr r0, [r4, #96]
	movs r1, #0
	str r1, [sp, #0]
	movs r2, #1
	movs r3, #0
	bl sub_082FB9BC
.L082F8DDC:
	add sp, #4
	pop {r4}
	pop {r0}
	bx r0
	.4byte 0x0000FFFF
	.4byte 0x082F890D
