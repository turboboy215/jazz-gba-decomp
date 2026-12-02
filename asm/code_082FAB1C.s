	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082FAB1C
	.thumb_func
sub_082FAB1C:
	push {r4, r5, r6, r7, lr}
	mov r7, sl
	mov r6, r9
	mov r5, r8
	push {r5, r6, r7}
	sub sp, #20
	adds r5, r0, #0
	ldr r0, [r5, #20]
	ldr r1, [r5, #24]
	ldr r2, [r5, #28]
	movs r4, #8
	negs r4, r4
	str r4, [sp, #0]
	movs r6, #8
	str r6, [sp, #4]
	str r6, [sp, #8]
	adds r3, r4, #0
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082FAB6E
	ldr r0, [r5, #20]
	ldr r1, [r5, #24]
	movs r2, #0
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082FAB6E
	ldr r0, [r5, #20]
	ldr r1, [r5, #24]
	ldr r2, [r5, #32]
	str r6, [sp, #0]
	str r4, [sp, #4]
	adds r3, r4, #0
	bl sub_08000900
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FAB94
.L082FAB6E:
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #24]
	str r0, [r1, #0]
	adds r4, r5, #0
	adds r4, #40
	ldr r1, [pc, #20]
	adds r0, r4, #0
	bl sub_080003FC
	adds r0, r4, #0
	bl sub_080006AC
	b .L082FAD04
	movs r0, r0
	add r5, sp, #116
	lsrs r7, r5, #32
	str r0, [r2, #120]
	lsrs r7, r2, #32
.L082FAB94:
	ldr r0, [r5, #20]
	ldr r1, [r5, #28]
	adds r0, r0, r1
	str r0, [r5, #20]
	ldr r0, [r5, #24]
	ldr r1, [r5, #32]
	adds r0, r0, r1
	str r0, [r5, #24]
	bl sub_08003490
	lsls r0, r0, #24
	lsrs r4, r0, #24
	cmp r4, #0
	beq .L082FAC8C
	movs r0, #0
	mov r9, r0
	adds r7, r5, #0
	adds r7, #40
	movs r1, #144
	adds r1, r1, r5
	mov r8, r1
	movs r2, #140
	adds r2, r2, r5
	mov sl, r2
	adds r6, r7, #0
	str r0, [sp, #16]
.L082FABC8:
	ldr r0, [pc, #172]
	ldr r3, [sp, #16]
	adds r4, r3, r0
	ldrb r0, [r4, #1]
	cmp r0, #0
	beq .L082FAC2A
	mov r1, r8
	ldr r0, [r1, #0]
	ldr r0, [r0, #16]
	cmp r4, r0
	beq .L082FAC2A
	adds r0, r5, #0
	adds r1, r4, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FAC2A
	ldr r0, [pc, #140]
	mov r2, sl
	str r0, [r2, #0]
	adds r0, r6, #0
	ldr r1, [pc, #136]
	bl sub_080003FC
	adds r0, r6, #0
	bl sub_080006AC
	movs r0, #2
	str r0, [sp, #0]
	add r1, sp, #4
	movs r0, #1
	strb r0, [r1, #0]
	add r1, sp, #8
	movs r0, #0
	strb r0, [r1, #0]
	adds r0, r4, #0
	movs r1, #9
	movs r2, #128
	movs r3, #2
	bl sub_08306DD4
	ldr r1, [pc, #100]
	add r1, r9
	mov r3, r8
	ldr r0, [r3, #0]
	ldr r0, [r0, #16]
	ldrb r0, [r0, #0]
	strb r0, [r1, #0]
.L082FAC2A:
	ldr r0, [r5, #20]
	asrs r0, r0, #8
	ldr r1, [r5, #24]
	asrs r1, r1, #8
	mov r3, r8
	ldr r2, [r3, #0]
	ldr r3, [r2, #16]
	ldr r2, [r3, #52]
	asrs r2, r2, #8
	ldr r3, [r3, #56]
	asrs r3, r3, #8
	movs r4, #250
	lsls r4, r4, #1
	str r4, [sp, #0]
	bl sub_08000BB4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082FAC64
	ldr r0, [pc, #52]
	mov r1, sl
	str r0, [r1, #0]
	adds r0, r6, #0
	ldr r1, [pc, #36]
	bl sub_080003FC
	adds r0, r6, #0
	bl sub_080006AC
.L082FAC64:
	ldr r2, [sp, #16]
	adds r2, #248
	str r2, [sp, #16]
	movs r3, #1
	add r9, r3
	mov r0, r9
	cmp r0, #3
	bls .L082FABC8
	b .L082FACD8
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
	add r5, sp, #116
	lsrs r7, r5, #32
	str r0, [r2, #120]
	lsrs r7, r2, #32
	ldr r4, [r5, r3]
	lsls r0, r0, #12
	add r7, pc, #452
	lsrs r7, r5, #32
.L082FAC8C:
	adds r0, r5, #0
	add r1, sp, #12
	bl sub_08001238
	lsls r0, r0, #24
	lsrs r0, r0, #24
	adds r7, r5, #0
	adds r7, #40
	cmp r0, #1
	bne .L082FACD8
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #40]
	str r0, [r1, #0]
	ldr r1, [pc, #40]
	adds r0, r7, #0
	bl sub_080003FC
	adds r0, r7, #0
	bl sub_080006AC
	ldr r0, [sp, #12]
	movs r1, #2
	str r1, [sp, #0]
	add r1, sp, #4
	strb r4, [r1, #0]
	add r1, sp, #8
	strb r4, [r1, #0]
	movs r1, #9
	movs r2, #20
	movs r3, #2
	bl sub_08306DD4
	b .L082FAD04
	add r5, sp, #116
	lsrs r7, r5, #32
	str r0, [r2, #120]
	lsrs r7, r2, #32
.L082FACD8:
	ldrh r1, [r5, #6]
	movs r2, #6
	ldrsh r0, [r5, r2]
	cmp r0, #0
	ble .L082FACE8
	subs r0, r1, #1
	strh r0, [r5, #6]
	b .L082FACFE
.L082FACE8:
	adds r0, r5, #0
	adds r0, #140
	ldr r1, [pc, #36]
	str r1, [r0, #0]
	ldr r1, [pc, #36]
	adds r0, r7, #0
	bl sub_080003FC
	adds r0, r7, #0
	bl sub_080006AC
.L082FACFE:
	adds r0, r7, #0
	bl sub_08000704
.L082FAD04:
	add sp, #20
	pop {r3, r4, r5}
	mov r8, r3
	mov r9, r4
	mov sl, r5
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.4byte 0x082FAD1D
	.4byte 0x08176790

	.thumb
	.align 1, 0
	.global sub_082FAD1C
	.thumb_func
sub_082FAD1C:
	push {r4, r5, r6, r7, lr}
	sub sp, #16
	adds r5, r0, #0
	bl sub_08003490
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FAD58
	adds r4, r5, #0
	adds r4, #40
	ldr r1, [r5, #20]
	asrs r1, r1, #8
	ldr r2, [r5, #24]
	asrs r2, r2, #8
	adds r0, r4, #0
	bl sub_083020A8
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FAD6E
	movs r1, #10
	ldrsh r0, [r5, r1]
	cmp r0, #0
	bne .L082FAD6E
	movs r0, #1
	strh r0, [r5, #10]
	movs r0, #41
	bl sub_083189D0
	b .L082FAD6E
.L082FAD58:
	movs r1, #10
	ldrsh r0, [r5, r1]
	adds r4, r5, #0
	adds r4, #40
	cmp r0, #0
	bne .L082FAD6E
	movs r0, #1
	strh r0, [r5, #10]
	movs r0, #41
	bl sub_083189D0
.L082FAD6E:
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082FAD7E
	adds r0, r4, #0
	movs r1, #1
	bl sub_08000680
	b .L082FAD86
.L082FAD7E:
	adds r0, r4, #0
	movs r1, #0
	bl sub_08000680
.L082FAD86:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082FAD9A
	adds r0, r5, #0
	bl sub_082F4B78
	b .L082FAE60
.L082FAD9A:
	movs r6, #1
	ldrh r1, [r5, #8]
	subs r0, r6, r1
	movs r7, #0
	strh r0, [r5, #8]
	lsls r0, r0, #16
	cmp r0, #0
	beq .L082FAE60
	bl sub_08003490
	lsls r0, r0, #24
	lsrs r4, r0, #24
	cmp r4, #0
	beq .L082FAE0C
	movs r6, #0
	ldr r4, [pc, #72]
.L082FADBA:
	ldrb r0, [r4, #1]
	cmp r0, #0
	beq .L082FADFA
	adds r0, r5, #0
	adds r1, r4, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FADFA
	movs r0, #2
	str r0, [sp, #0]
	add r1, sp, #4
	movs r0, #1
	strb r0, [r1, #0]
	add r1, sp, #8
	movs r0, #0
	strb r0, [r1, #0]
	adds r0, r4, #0
	movs r1, #1
	movs r2, #4
	movs r3, #2
	bl sub_08306DD4
	ldr r1, [pc, #28]
	adds r1, r6, r1
	adds r0, r5, #0
	adds r0, #144
	ldr r0, [r0, #0]
	ldr r0, [r0, #16]
	ldrb r0, [r0, #0]
	strb r0, [r1, #0]
.L082FADFA:
	adds r4, #248
	adds r6, #1
	cmp r6, #3
	bls .L082FADBA
	b .L082FAE60
	movs r5, #12
	lsls r0, r0, #12
	ldr r4, [r5, r3]
	lsls r0, r0, #12
.L082FAE0C:
	adds r0, r5, #0
	add r1, sp, #12
	bl sub_08001238
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082FAE32
	ldr r0, [sp, #12]
	str r4, [sp, #0]
	add r1, sp, #4
	strb r7, [r1, #0]
	add r1, sp, #8
	strb r7, [r1, #0]
	movs r1, #1
	movs r2, #4
	movs r3, #2
	bl sub_08306DD4
.L082FAE32:
	adds r4, r5, #0
	adds r4, #144
	ldr r0, [r4, #0]
	ldr r1, [r0, #16]
	adds r0, r5, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082FAE60
	ldr r0, [r4, #0]
	ldr r0, [r0, #16]
	movs r1, #2
	str r1, [sp, #0]
	add r1, sp, #4
	strb r6, [r1, #0]
	add r1, sp, #8
	strb r6, [r1, #0]
	movs r1, #1
	movs r2, #2
	movs r3, #2
	bl sub_08306DD4
.L082FAE60:
	add sp, #16
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
