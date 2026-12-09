	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EF124
	.thumb_func
sub_082EF124:
	push {r4, r5, r6, r7, lr}
	sub sp, #12
	adds r5, r0, #0
	adds r0, #48
	ldrb r3, [r0, #0]
	cmp r3, #1
	bne .L082EF13E
	ldr r0, [pc, #116]
	ldr r1, [r0, #52]
	adds r6, r0, #0
	ldr r2, [r5, #52]
	cmp r1, r2
	blt .L082EF14E
.L082EF13E:
	cmp r3, #0
	bne .L082EF1F8
	ldr r0, [pc, #100]
	ldr r1, [r0, #52]
	adds r6, r0, #0
	ldr r2, [r5, #52]
	cmp r1, r2
	ble .L082EF1F8
.L082EF14E:
	ldr r3, [r5, #56]
	ldr r1, [pc, #88]
	adds r0, r3, r1
	ldr r1, [r6, #56]
	cmp r1, r0
	ble .L082EF1F8
	movs r4, #140
	lsls r4, r4, #7
	adds r0, r3, r4
	cmp r1, r0
	bge .L082EF1F8
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EF1B4
	asrs r4, r2, #8
	ldr r0, [r6, #52]
	asrs r0, r0, #8
	cmp r4, r0
	bge .L082EF1EC
	movs r7, #8
	negs r7, r7
	movs r6, #8
.L082EF17E:
	lsls r0, r4, #8
	ldr r1, [r5, #56]
	ldr r2, [pc, #44]
	adds r1, r1, r2
	str r7, [sp, #0]
	str r6, [sp, #4]
	str r6, [sp, #8]
	movs r2, #8
	adds r3, r7, #0
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EF1F8
	adds r4, #8
	ldr r0, [pc, #8]
	ldr r0, [r0, #52]
	asrs r0, r0, #8
	cmp r4, r0
	blt .L082EF17E
	b .L082EF1EC
	movs r5, #12
	lsls r0, r0, #12
	beq .L082EF1B0
	.2byte 0xffff @ .raw
.L082EF1B0:
	bvs .L082EF1B4
	.2byte 0xffff @ .raw
.L082EF1B4:
	asrs r4, r2, #8
	ldr r0, [r6, #52]
	asrs r0, r0, #8
	cmp r4, r0
	ble .L082EF1EC
	movs r6, #8
	negs r6, r6
	movs r7, #8
.L082EF1C4:
	lsls r0, r4, #8
	ldr r1, [r5, #56]
	ldr r2, [pc, #36]
	adds r1, r1, r2
	str r6, [sp, #0]
	str r7, [sp, #4]
	str r7, [sp, #8]
	adds r2, r6, #0
	adds r3, r6, #0
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EF1F8
	subs r4, #8
	ldr r0, [pc, #16]
	ldr r0, [r0, #52]
	asrs r0, r0, #8
	cmp r4, r0
	bgt .L082EF1C4
.L082EF1EC:
	movs r0, #1
	b .L082EF1FA
	bvs .L082EF1F4
	.2byte 0xffff @ .raw
.L082EF1F4:
	movs r5, #12
	lsls r0, r0, #12
.L082EF1F8:
	movs r0, #0
.L082EF1FA:
	add sp, #12
	pop {r4, r5, r6, r7}
	pop {r1}
	bx r1
	.2byte 0x0000
