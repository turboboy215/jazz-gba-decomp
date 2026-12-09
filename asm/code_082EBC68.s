	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EBC68
	.thumb_func
sub_082EBC68:
	push {r4, r5, r6, r7, lr}
	sub sp, #12
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #3
	beq .L082EBCC2
	movs r0, #3
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
	adds r2, r5, #0
	adds r2, #48
	ldrb r0, [r2, #0]
	cmp r0, #0
	bne .L082EBC9C
	ldr r0, [r5, #52]
	asrs r0, r0, #8
	ldr r1, [pc, #8]
	cmp r0, r1
	ble .L082EBCA8
	movs r0, #1
	b .L082EBCA6
	lsls r7, r0, #7
	movs r0, r0
.L082EBC9C:
	ldr r0, [r5, #52]
	asrs r0, r0, #8
	cmp r0, #88
	bgt .L082EBCA8
	movs r0, #0
.L082EBCA6:
	strb r0, [r2, #0]
.L082EBCA8:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #1
	bne .L082EBCBC
	ldr r0, [pc, #4]
	b .L082EBCC0
	movs r0, r0
	.2byte 0xfe70 @ .raw
	.2byte 0xffff @ .raw
.L082EBCBC:
	movs r0, #200
	lsls r0, r0, #1
.L082EBCC0:
	str r0, [r5, #64]
.L082EBCC2:
	adds r0, r5, #0
	adds r0, #48
	ldrb r2, [r0, #0]
	adds r6, r0, #0
	cmp r2, #0
	bne .L082EBCE8
	ldr r1, [r5, #64]
	ldr r0, [pc, #16]
	cmp r1, r0
	bgt .L082EBCDC
	adds r0, r1, #0
	adds r0, #10
	str r0, [r5, #64]
.L082EBCDC:
	adds r0, r5, #0
	adds r0, #80
	strh r2, [r0, #0]
	b .L082EBCFE
	lsls r3, r0, #14
	movs r0, r0
.L082EBCE8:
	ldr r1, [r5, #64]
	ldr r0, [pc, #40]
	cmp r1, r0
	ble .L082EBCF6
	adds r0, r1, #0
	subs r0, #10
	str r0, [r5, #64]
.L082EBCF6:
	adds r1, r5, #0
	adds r1, #80
	ldr r0, [pc, #28]
	strh r0, [r1, #0]
.L082EBCFE:
	ldrb r0, [r6, #0]
	cmp r0, #1
	bne .L082EBD1C
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #2
	bl sub_08000680
	b .L082EBD28
	movs r0, r0
	.2byte 0xfc7c @ .raw
	.2byte 0xffff @ .raw
	.2byte 0xff9c @ .raw
	movs r0, r0
.L082EBD1C:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #3
	bl sub_08000680
.L082EBD28:
	adds r7, r4, #0
	ldr r4, [pc, #60]
	adds r0, r4, #0
	adds r1, r5, #0
	movs r2, #0
	bl sub_08000D04
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082EBD92
	ldrb r2, [r6, #0]
	cmp r2, #1
	bne .L082EBD6C
	ldr r1, [r4, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	bge .L082EBD92
	movs r1, #0
	movs r0, #0
	strh r2, [r5, #10]
	str r0, [sp, #0]
	add r0, sp, #4
	strb r1, [r0, #0]
	add r0, sp, #8
	strb r1, [r0, #0]
	adds r0, r4, #0
	movs r1, #3
	movs r2, #0
	movs r3, #0
	bl sub_08306DD4
	b .L082EBD92
	movs r5, #12
	lsls r0, r0, #12
.L082EBD6C:
	ldr r1, [r4, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	ble .L082EBD92
	movs r2, #0
	movs r1, #0
	movs r0, #1
	strh r0, [r5, #10]
	str r1, [sp, #0]
	add r0, sp, #4
	strb r2, [r0, #0]
	add r0, sp, #8
	strb r2, [r0, #0]
	adds r0, r4, #0
	movs r1, #3
	movs r2, #0
	movs r3, #1
	bl sub_08306DD4
.L082EBD92:
	ldrh r0, [r5, #10]
	cmp r0, #1
	bne .L082EBE0C
	ldrb r0, [r6, #0]
	cmp r0, #0
	bne .L082EBDCE
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	ldr r2, [r5, #64]
	movs r3, #8
	negs r3, r3
	movs r4, #32
	negs r4, r4
	str r4, [sp, #0]
	movs r4, #90
	str r4, [sp, #4]
	subs r4, #106
	str r4, [sp, #8]
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082EBE60
	ldr r0, [r5, #52]
	movs r1, #228
	lsls r1, r1, #9
	cmp r0, r1
	ble .L082EBDFC
	str r1, [r5, #56]
	b .L082EBDFC
.L082EBDCE:
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	ldr r2, [r5, #64]
	movs r3, #90
	negs r3, r3
	movs r4, #32
	negs r4, r4
	str r4, [sp, #0]
	movs r4, #8
	str r4, [sp, #4]
	subs r4, #24
	str r4, [sp, #8]
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082EBE60
	ldr r1, [r5, #52]
	ldr r0, [pc, #20]
	cmp r1, r0
	bgt .L082EBDFC
	adds r0, #1
	str r0, [r5, #56]
.L082EBDFC:
	adds r0, r5, #0
	movs r1, #5
	bl sub_082EB4E0
	b .L082EBE68
	movs r0, r0
	adds r7, #255
	movs r0, r0
.L082EBE0C:
	ldrb r0, [r6, #0]
	cmp r0, #0
	bne .L082EBE36
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	ldr r2, [r5, #64]
	movs r3, #8
	negs r3, r3
	movs r4, #32
	negs r4, r4
	str r4, [sp, #0]
	movs r4, #24
	str r4, [sp, #4]
	subs r4, #40
	str r4, [sp, #8]
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EBE56
	b .L082EBE60
.L082EBE36:
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	ldr r2, [r5, #64]
	movs r3, #16
	negs r3, r3
	movs r4, #32
	negs r4, r4
	str r4, [sp, #0]
	movs r4, #8
	str r4, [sp, #4]
	str r3, [sp, #8]
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082EBE60
.L082EBE56:
	adds r0, r5, #0
	movs r1, #4
	bl sub_082EB4E0
	b .L082EBE68
.L082EBE60:
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	adds r0, r0, r1
	str r0, [r5, #52]
.L082EBE68:
	ldr r0, [r5, #52]
	asrs r0, r0, #8
	cmp r0, #33
	bgt .L082EBE78
	adds r0, r5, #0
	movs r1, #4
	bl sub_082EB4E0
.L082EBE78:
	adds r0, r7, #0
	bl sub_08000704
	adds r0, r5, #0
	bl sub_082EB3A8
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EBEA2
	adds r0, r5, #0
	bl sub_082EB478
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EBEA2
	adds r0, r5, #0
	movs r1, #7
	bl sub_082EB4E0
.L082EBEA2:
	add sp, #12
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
	.2byte 0x0000
