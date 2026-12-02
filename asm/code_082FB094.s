	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082FB094
	.thumb_func
sub_082FB094:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	sub sp, #16
	adds r5, r0, #0
	ldrh r1, [r5, #8]
	movs r2, #8
	ldrsh r0, [r5, r2]
	cmp r0, #0
	ble .L082FB0AE
	subs r0, r1, #1
	strh r0, [r5, #8]
	b .L082FB1F4
.L082FB0AE:
	ldrh r1, [r5, #12]
	movs r2, #12
	ldrsh r0, [r5, r2]
	cmp r0, #0
	ble .L082FB0F8
	subs r0, r1, #1
	strh r0, [r5, #12]
	movs r0, #1
	strb r0, [r5, #4]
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
	bne .L082FB0F8
	ldr r0, [r5, #20]
	ldr r1, [r5, #28]
	adds r0, r0, r1
	str r0, [r5, #20]
	ldr r1, [r5, #24]
	movs r2, #128
	lsls r2, r2, #4
	adds r1, r1, r2
	movs r2, #0
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FB108
.L082FB0F8:
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #4]
	str r0, [r1, #0]
	b .L082FB1F4
	movs r0, r0
	.2byte 0xb201 @ .raw sxth r1, r0
	lsrs r7, r5, #32
.L082FB108:
	ldr r0, [r5, #24]
	ldr r1, [r5, #32]
	adds r0, r0, r1
	str r0, [r5, #24]
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082FB124
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #1
	bl sub_08000680
	b .L082FB130
.L082FB124:
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #0
	bl sub_08000680
.L082FB130:
	adds r0, r4, #0
	bl sub_08000704
	bl sub_08003490
	lsls r0, r0, #24
	lsrs r4, r0, #24
	cmp r4, #0
	beq .L082FB1A8
	movs r6, #0
	adds r7, r5, #0
	adds r7, #144
	mov r8, r6
.L082FB14A:
	ldr r0, [r7, #0]
	ldr r1, [pc, #80]
	mov r2, r8
	adds r4, r2, r1
	ldr r0, [r0, #16]
	cmp r0, r4
	beq .L082FB194
	ldrb r0, [r4, #1]
	cmp r0, #0
	beq .L082FB194
	adds r0, r5, #0
	adds r1, r4, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FB194
	movs r0, #2
	str r0, [sp, #0]
	add r1, sp, #4
	movs r0, #1
	strb r0, [r1, #0]
	add r1, sp, #8
	movs r0, #0
	strb r0, [r1, #0]
	adds r0, r4, #0
	movs r1, #10
	movs r2, #10
	movs r3, #2
	bl sub_08306DD4
	ldr r1, [pc, #24]
	adds r1, r6, r1
	ldr r0, [r7, #0]
	ldr r0, [r0, #16]
	ldrb r0, [r0, #0]
	strb r0, [r1, #0]
.L082FB194:
	movs r0, #248
	add r8, r0
	adds r6, #1
	cmp r6, #3
	bls .L082FB14A
	b .L082FB1D2
	movs r5, #12
	lsls r0, r0, #12
	ldr r4, [r5, r3]
	lsls r0, r0, #12
.L082FB1A8:
	adds r0, r5, #0
	add r1, sp, #12
	bl sub_08001238
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082FB1D2
	ldr r0, [sp, #12]
	movs r1, #2
	str r1, [sp, #0]
	add r1, sp, #4
	strb r4, [r1, #0]
	add r1, sp, #8
	strb r4, [r1, #0]
	movs r1, #10
	movs r2, #5
	movs r3, #2
	bl sub_08306DD4
	b .L082FB1F4
.L082FB1D2:
	bl sub_08003490
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082FB1F4
	ldr r0, [r5, #20]
	asrs r0, r0, #8
	ldr r1, [r5, #24]
	asrs r1, r1, #8
	bl sub_08302078
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082FB1F4
	adds r0, r5, #0
	bl sub_082F4B78
.L082FB1F4:
	add sp, #16
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
