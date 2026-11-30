	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F7470
	.thumb_func
sub_082F7470:
	push {r4, r5, lr}
	sub sp, #12
	adds r5, r0, #0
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
	beq .L082F74D0
	adds r4, r5, #0
	adds r4, #40
	ldr r1, [pc, #32]
	adds r0, r4, #0
	bl sub_080003FC
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #24]
	str r0, [r1, #0]
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082F74C0
	adds r0, r4, #0
	movs r1, #0
	bl sub_08000680
	b .L082F74C8
	movs r0, r0
	str r0, [r2, #120]
	lsrs r7, r2, #32
	strb r1, [r0, #22]
	lsrs r7, r5, #32
.L082F74C0:
	adds r0, r4, #0
	movs r1, #1
	bl sub_08000680
.L082F74C8:
	adds r0, r4, #0
	bl sub_080006AC
	b .L082F7578
.L082F74D0:
	ldr r0, [r5, #20]
	ldr r1, [r5, #28]
	adds r0, r0, r1
	str r0, [r5, #20]
	asrs r0, r0, #8
	ldr r1, [r5, #24]
	asrs r1, r1, #8
	bl sub_08302078
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F74EE
	adds r0, r5, #0
	bl sub_082F4B78
.L082F74EE:
	ldr r1, [pc, #32]
	adds r0, r5, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F7570
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082F7514
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #1
	bl sub_08000680
	b .L082F7520
	movs r5, #12
	lsls r0, r0, #12
.L082F7514:
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #0
	bl sub_08000680
.L082F7520:
	adds r0, r4, #0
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
	adds r0, r4, #0
	bl sub_080003FC
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #20]
	str r0, [r1, #0]
	b .L082F7578
	movs r5, #12
	lsls r0, r0, #12
	str r0, [r5, #100]
	lsrs r5, r7, #32
	strb r6, [r4, #21]
	lsls r0, r0, #8
	str r0, [r2, #120]
	lsrs r7, r2, #32
	strb r1, [r3, #14]
	lsrs r7, r5, #32
.L082F7570:
	adds r0, r5, #0
	adds r0, #40
	bl sub_08000704
.L082F7578:
	add sp, #12
	pop {r4, r5}
	pop {r0}
	bx r0
