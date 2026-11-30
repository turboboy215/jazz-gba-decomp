	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F4D44
	.thumb_func
sub_082F4D44:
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
	beq .L082F4DAC
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #40]
	str r0, [r1, #0]
	movs r0, #45
	bl sub_0831683C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F4D80
	movs r0, #45
	bl sub_083189D0
.L082F4D80:
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082F4D98
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #3
	bl sub_08000680
	b .L082F4DA4
	ldr r6, [pc, #468]
	lsrs r7, r5, #32
.L082F4D98:
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #2
	bl sub_08000680
.L082F4DA4:
	adds r0, r4, #0
	bl sub_080006AC
	b .L082F4E6C
.L082F4DAC:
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
	bne .L082F4DCA
	adds r0, r5, #0
	bl sub_082F4B78
.L082F4DCA:
	ldr r1, [pc, #32]
	adds r0, r5, #0
	bl sub_0800104C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F4E64
	ldrb r0, [r5, #14]
	cmp r0, #0
	bne .L082F4DF0
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #3
	bl sub_08000680
	b .L082F4DFC
	movs r5, #12
	lsls r0, r0, #12
.L082F4DF0:
	adds r4, r5, #0
	adds r4, #40
	adds r0, r4, #0
	movs r1, #2
	bl sub_08000680
.L082F4DFC:
	adds r0, r4, #0
	bl sub_080006AC
	ldr r0, [pc, #80]
	ldr r2, [pc, #80]
	ldr r1, [pc, #84]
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
	adds r1, r5, #0
	adds r1, #140
	ldr r0, [pc, #52]
	str r0, [r1, #0]
	movs r0, #45
	bl sub_0831683C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F4E6C
	ldr r0, [r5, #20]
	asrs r0, r0, #8
	ldr r1, [r5, #24]
	asrs r1, r1, #8
	bl sub_08302078
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F4E6C
	movs r0, #45
	bl sub_083189D0
	b .L082F4E6C
	movs r5, #12
	lsls r0, r0, #12
	str r0, [r2, #92]
	lsrs r5, r7, #32
	strb r6, [r4, #21]
	lsls r0, r0, #8
	ldr r6, [pc, #468]
	lsrs r7, r5, #32
.L082F4E64:
	adds r0, r5, #0
	adds r0, #40
	bl sub_08000704
.L082F4E6C:
	add sp, #12
	pop {r4, r5}
	pop {r0}
	bx r0
