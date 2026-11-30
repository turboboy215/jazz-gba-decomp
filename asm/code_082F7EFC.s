	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F7EFC
	.thumb_func
sub_082F7EFC:
	push {r4, r5, r6, lr}
	sub sp, #12
	adds r5, r0, #0
	ldrh r1, [r5, #8]
	movs r2, #8
	ldrsh r0, [r5, r2]
	cmp r0, #199
	bgt .L082F7F10
	adds r0, r1, #1
	strh r0, [r5, #8]
.L082F7F10:
	movs r3, #8
	ldrsh r0, [r5, r3]
	cmp r0, #15
	ble .L082F7FB4
	ldr r0, [pc, #28]
	ldr r2, [r0, #52]
	movs r1, #160
	lsls r1, r1, #5
	adds r0, r2, r1
	ldr r1, [r5, #20]
	cmp r1, r0
	ble .L082F7F40
	ldr r1, [r5, #28]
	ldr r0, [pc, #16]
	cmp r1, r0
	ble .L082F7F68
	adds r0, r1, #0
	subs r0, #15
	b .L082F7F66
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
	.2byte 0xfe70 @ .raw
	.2byte 0xffff @ .raw
.L082F7F40:
	movs r3, #160
	lsls r3, r3, #4
	adds r0, r2, r3
	cmp r1, r0
	bge .L082F7F5C
	ldr r1, [r5, #28]
	ldr r0, [pc, #8]
	cmp r1, r0
	bgt .L082F7F68
	adds r0, r1, #0
	adds r0, #15
	b .L082F7F66
	lsls r7, r1, #6
	movs r0, r0
.L082F7F5C:
	ldr r0, [r5, #28]
	adds r0, #99
	cmp r0, #198
	bhi .L082F7F68
	movs r0, #0
.L082F7F66:
	str r0, [r5, #28]
.L082F7F68:
	ldr r0, [pc, #24]
	ldr r2, [r0, #56]
	ldr r1, [pc, #24]
	adds r0, r2, r1
	ldr r1, [r5, #24]
	cmp r1, r0
	ble .L082F7F90
	ldr r1, [r5, #32]
	ldr r0, [pc, #16]
	cmp r1, r0
	ble .L082F7FB4
	adds r0, r1, #0
	subs r0, #15
	b .L082F7FB2
	movs r5, #12
	lsls r0, r0, #12
	.2byte 0xfb00 @ .raw
	.2byte 0xffff @ .raw
	.2byte 0xfe70 @ .raw
	.2byte 0xffff @ .raw
.L082F7F90:
	ldr r3, [pc, #20]
	adds r0, r2, r3
	cmp r1, r0
	bge .L082F7FB0
	ldr r1, [r5, #32]
	ldr r0, [pc, #16]
	cmp r1, r0
	bgt .L082F7FB4
	adds r0, r1, #0
	adds r0, #15
	b .L082F7FB2
	movs r0, r0
	.2byte 0xe700 @ b.n 0x82f7dac
	.2byte 0xffff @ .raw
	lsls r7, r1, #6
	movs r0, r0
.L082F7FB0:
	movs r0, #0
.L082F7FB2:
	str r0, [r5, #32]
.L082F7FB4:
	ldr r1, [r5, #28]
	cmp r1, #0
	bge .L082F7FCA
	ldr r0, [r5, #32]
	cmp r0, #0
	ble .L082F7FCA
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #6
	b .L082F802A
.L082F7FCA:
	cmp r1, #0
	ble .L082F7FEC
	ldr r0, [r5, #32]
	cmp r0, #0
	bge .L082F7FDE
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #2
	b .L082F802A
.L082F7FDE:
	cmp r0, #0
	ble .L082F7FEC
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #5
	b .L082F802A
.L082F7FEC:
	cmp r1, #0
	bge .L082F8000
	ldr r0, [r5, #32]
	cmp r0, #0
	bge .L082F8000
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #3
	b .L082F802A
.L082F8000:
	cmp r1, #0
	ble .L082F800E
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #0
	b .L082F802A
.L082F800E:
	ldr r0, [r5, #32]
	cmp r0, #0
	ble .L082F801E
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #4
	b .L082F802A
.L082F801E:
	cmp r0, #0
	bge .L082F8032
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #1
.L082F802A:
	bl sub_08000680
	adds r6, r4, #0
	b .L082F8042
.L082F8032:
	adds r6, r5, #0
	adds r6, #40
	cmp r1, #0
	bge .L082F8042
	adds r0, r6, #0
	movs r1, #7
	bl sub_08000680
.L082F8042:
	ldrh r0, [r5, #6]
	adds r0, #1
	strh r0, [r5, #6]
	ldr r0, [r5, #20]
	ldr r1, [r5, #24]
	ldr r2, [r5, #28]
	movs r3, #8
	negs r3, r3
	str r3, [sp, #0]
	movs r4, #8
	str r4, [sp, #4]
	str r4, [sp, #8]
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F8070
	movs r0, #6
	ldrsh r1, [r5, r0]
	movs r0, #150
	lsls r0, r0, #1
	cmp r1, r0
	ble .L082F80A8
.L082F8070:
	ldr r1, [pc, #28]
	adds r0, r6, #0
	bl sub_080003FC
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #20]
	str r0, [r1, #0]
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082F8098
	adds r0, r6, #0
	movs r1, #0
	bl sub_08000680
	b .L082F80A0
	str r0, [r2, #120]
	lsrs r7, r2, #32
	strh r1, [r3, #10]
	lsrs r7, r5, #32
.L082F8098:
	adds r0, r6, #0
	movs r1, #1
	bl sub_08000680
.L082F80A0:
	adds r0, r6, #0
	bl sub_080006AC
	b .L082F814E
.L082F80A8:
	ldr r0, [r5, #20]
	ldr r1, [r5, #28]
	adds r0, r0, r1
	str r0, [r5, #20]
	ldr r1, [r5, #24]
	ldr r2, [r5, #32]
	adds r1, r1, r2
	str r1, [r5, #24]
	asrs r0, r0, #8
	asrs r1, r1, #8
	bl sub_08302078
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F80CC
	adds r0, r5, #0
	bl sub_082F4B78
.L082F80CC:
	ldr r1, [pc, #28]
	adds r0, r5, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F8148
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082F80F0
	adds r0, r6, #0
	movs r1, #0
	bl sub_08000680
	b .L082F80F8
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L082F80F0:
	adds r0, r6, #0
	movs r1, #1
	bl sub_08000680
.L082F80F8:
	adds r0, r6, #0
	bl sub_080006AC
	ldr r0, [pc, #52]
	ldr r2, [pc, #52]
	ldr r1, [pc, #56]
	ldrb r1, [r1, #0]
	lsls r1, r1, #1
	adds r1, r1, r2
	ldrh r2, [r1, #0]
	movs r1, #90
	str r1, [sp, #0]
	add r1, sp, #4
	movs r3, #1
	strb r3, [r1, #0]
	add r1, sp, #8
	strb r3, [r1, #0]
	movs r1, #1
	movs r3, #2
	bl sub_08306DD4
	ldr r1, [pc, #28]
	adds r0, r6, #0
	bl sub_080003FC
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #20]
	str r0, [r1, #0]
	b .L082F814E
	movs r5, #12
	lsls r0, r0, #12
	str r0, [r7, #100]
	lsrs r5, r7, #32
	strb r6, [r4, #21]
	lsls r0, r0, #8
	str r0, [r2, #120]
	lsrs r7, r2, #32
	strh r1, [r3, #10]
	lsrs r7, r5, #32
.L082F8148:
	adds r0, r6, #0
	bl sub_08000704
.L082F814E:
	add sp, #12
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.2byte 0x0000
