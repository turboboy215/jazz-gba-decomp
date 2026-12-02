	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F8ED0
	.thumb_func
sub_082F8ED0:
	push {r4, r5, r6, r7, lr}
	mov r7, r9
	mov r6, r8
	push {r6, r7}
	sub sp, #16
	adds r5, r0, #0
	ldr r0, [r5, #20]
	ldr r1, [r5, #24]
	ldr r2, [r5, #28]
	movs r6, #6
	negs r6, r6
	str r6, [sp, #0]
	movs r7, #6
	str r7, [sp, #4]
	str r7, [sp, #8]
	adds r3, r6, #0
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F8F08
	movs r0, #1
	ldrb r1, [r5, #14]
	subs r0, r0, r1
	strb r0, [r5, #14]
	ldr r0, [r5, #28]
	negs r0, r0
	str r0, [r5, #28]
.L082F8F08:
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	bl sub_08000704
	ldr r0, [r5, #20]
	ldr r1, [r5, #28]
	adds r0, r0, r1
	str r0, [r5, #20]
	ldr r1, [r5, #24]
	ldr r2, [r5, #32]
	str r6, [sp, #0]
	str r7, [sp, #4]
	adds r3, r6, #0
	bl sub_08000900
	lsls r0, r0, #24
	mov r8, r4
	cmp r0, #0
	beq .L082F8F36
	ldr r0, [r5, #32]
	negs r0, r0
	str r0, [r5, #32]
.L082F8F36:
	ldr r0, [r5, #24]
	ldr r1, [r5, #32]
	adds r0, r0, r1
	str r0, [r5, #24]
	adds r1, #64
	str r1, [r5, #32]
	bl sub_08003490
	lsls r0, r0, #24
	lsrs r4, r0, #24
	cmp r4, #0
	beq .L082F8FE0
	movs r7, #0
	ldr r4, [pc, #124]
	mov r9, r8
.L082F8F54:
	ldrb r0, [r4, #1]
	cmp r0, #0
	beq .L082F8FC6
	adds r0, r5, #0
	adds r1, r4, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F8FC6
	movs r2, #1
	adds r0, r5, #0
	adds r0, #144
	ldr r1, [r0, #0]
	adds r6, r0, #0
	cmp r1, r4
	bne .L082F8F86
	ldrh r1, [r5, #8]
	movs r3, #8
	ldrsh r0, [r5, r3]
	cmp r0, #0
	ble .L082F8F86
	subs r0, r1, #1
	strh r0, [r5, #8]
	movs r2, #0
.L082F8F86:
	cmp r2, #0
	beq .L082F8FC6
	mov r0, r9
	ldr r1, [pc, #68]
	bl sub_080003FC
	mov r0, r9
	bl sub_080006AC
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #56]
	str r0, [r1, #0]
	movs r0, #2
	str r0, [sp, #0]
	add r1, sp, #4
	movs r0, #1
	strb r0, [r1, #0]
	add r1, sp, #8
	movs r0, #0
	strb r0, [r1, #0]
	adds r0, r4, #0
	movs r1, #5
	movs r2, #60
	movs r3, #2
	bl sub_08306DD4
	ldr r1, [pc, #28]
	adds r1, r7, r1
	ldr r0, [r6, #0]
	ldrb r0, [r0, #0]
	strb r0, [r1, #0]
.L082F8FC6:
	adds r4, #248
	adds r7, #1
	cmp r7, #3
	bls .L082F8F54
	b .L082F9078
	movs r5, #12
	lsls r0, r0, #12
	str r0, [r2, #120]
	lsrs r7, r2, #32
	str r0, [sp, #980]
	lsrs r7, r5, #32
	ldr r4, [r5, r3]
	lsls r0, r0, #12
.L082F8FE0:
	adds r0, r5, #0
	add r1, sp, #12
	bl sub_08001238
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082F901C
	ldr r1, [pc, #32]
	mov r0, r8
	bl sub_080003FC
	mov r0, r8
	bl sub_080006AC
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #20]
	str r0, [r1, #0]
	ldr r0, [sp, #12]
	str r4, [sp, #0]
	add r1, sp, #4
	strb r4, [r1, #0]
	add r1, sp, #8
	strb r4, [r1, #0]
	b .L082F905E
	str r0, [r2, #120]
	lsrs r7, r2, #32
	str r0, [sp, #980]
	lsrs r7, r5, #32
.L082F901C:
	ldrh r0, [r5, #8]
	movs r1, #8
	ldrsh r6, [r5, r1]
	cmp r6, #0
	bne .L082F9074
	adds r4, r5, #0
	adds r4, #144
	ldr r1, [r4, #0]
	adds r0, r5, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F9078
	ldr r1, [pc, #48]
	mov r0, r8
	bl sub_080003FC
	mov r0, r8
	bl sub_080006AC
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #36]
	str r0, [r1, #0]
	ldr r0, [r4, #0]
	movs r1, #45
	str r1, [sp, #0]
	add r2, sp, #4
	movs r1, #1
	strb r1, [r2, #0]
	add r1, sp, #8
	strb r6, [r1, #0]
.L082F905E:
	movs r1, #5
	movs r2, #15
	movs r3, #2
	bl sub_08306DD4
	b .L082F90D8
	movs r0, r0
	str r0, [r2, #120]
	lsrs r7, r2, #32
	str r0, [sp, #980]
	lsrs r7, r5, #32
.L082F9074:
	subs r0, #1
	strh r0, [r5, #8]
.L082F9078:
	ldr r0, [r5, #20]
	ldr r1, [r5, #24]
	movs r2, #192
	lsls r2, r2, #3
	adds r1, r1, r2
	movs r2, #0
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F90AE
	ldr r1, [r5, #32]
	cmp r1, #0
	blt .L082F90AE
	movs r3, #6
	ldrsh r0, [r5, r3]
	cmp r0, #0
	bne .L082F90C2
	movs r0, #6
	strh r0, [r5, #6]
	asrs r0, r1, #1
	negs r0, r0
	str r0, [r5, #32]
	ldr r1, [pc, #64]
	cmp r0, r1
	ble .L082F90AE
	str r1, [r5, #32]
.L082F90AE:
	ldrh r1, [r5, #6]
	movs r2, #6
	ldrsh r0, [r5, r2]
	cmp r0, #0
	beq .L082F90D8
	subs r0, r1, #1
	strh r0, [r5, #6]
	lsls r0, r0, #16
	cmp r0, #0
	bne .L082F90D8
.L082F90C2:
	ldr r1, [pc, #40]
	mov r0, r8
	bl sub_080003FC
	mov r0, r8
	bl sub_080006AC
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #24]
	str r0, [r1, #0]
.L082F90D8:
	add sp, #16
	pop {r3, r4}
	mov r8, r3
	mov r9, r4
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0xFFFFFE00
	.4byte 0x08176790
	.4byte 0x082F90F5

	.thumb
	.align 1, 0
	.global sub_082F90F4
	.thumb_func
sub_082F90F4:
	push {r4, r5, r6, r7, lr}
	mov r7, r8
	push {r7}
	sub sp, #16
	adds r5, r0, #0
	movs r1, #12
	ldrsh r0, [r5, r1]
	cmp r0, #0
	bne .L082F9110
	movs r0, #1
	strh r0, [r5, #12]
	movs r0, #33
	bl sub_083189D0
.L082F9110:
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082F9124
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #1
	bl sub_08000680
	b .L082F9130
.L082F9124:
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #0
	bl sub_08000680
.L082F9130:
	mov r8, r4
	movs r4, #1
	ldrh r1, [r5, #10]
	subs r0, r4, r1
	movs r7, #0
	strh r0, [r5, #10]
	lsls r0, r0, #16
	cmp r0, #0
	beq .L082F91F4
	bl sub_08003490
	lsls r0, r0, #24
	lsrs r6, r0, #24
	cmp r6, #0
	beq .L082F91A4
	movs r6, #0
	ldr r4, [pc, #72]
.L082F9152:
	ldrb r0, [r4, #1]
	cmp r0, #0
	beq .L082F9190
	adds r0, r5, #0
	adds r1, r4, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F9190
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
	ldrb r0, [r0, #0]
	strb r0, [r1, #0]
.L082F9190:
	adds r4, #248
	adds r6, #1
	cmp r6, #3
	bls .L082F9152
	b .L082F91F4
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
	ldr r4, [r5, r3]
	lsls r0, r0, #12
.L082F91A4:
	adds r0, r5, #0
	add r1, sp, #12
	bl sub_08001238
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082F91CA
	ldr r0, [sp, #12]
	str r6, [sp, #0]
	add r1, sp, #4
	strb r7, [r1, #0]
	add r1, sp, #8
	strb r7, [r1, #0]
	movs r1, #1
	movs r2, #4
	movs r3, #2
	bl sub_08306DD4
.L082F91CA:
	adds r6, r5, #0
	adds r6, #144
	ldr r1, [r6, #0]
	adds r0, r5, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F91F4
	ldr r0, [r6, #0]
	movs r1, #2
	str r1, [sp, #0]
	add r1, sp, #4
	strb r4, [r1, #0]
	add r1, sp, #8
	strb r4, [r1, #0]
	movs r1, #1
	movs r2, #4
	movs r3, #2
	bl sub_08306DD4
.L082F91F4:
	mov r0, r8
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F9206
	adds r0, r5, #0
	bl sub_082F4B78
.L082F9206:
	add sp, #16
	pop {r3}
	mov r8, r3
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.2byte 0x0000
