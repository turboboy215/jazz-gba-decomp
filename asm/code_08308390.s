	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08308390
	.thumb_func
sub_08308390:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrh r1, [r5, #26]
	movs r2, #26
	ldrsh r0, [r5, r2]
	cmp r0, #0
	bne .L083083F4
	ldr r1, [pc, #72]
	movs r2, #145
	lsls r2, r2, #6
	adds r0, r2, #0
	strh r0, [r1, #0]
	adds r1, #2
	ldr r2, [pc, #64]
	adds r0, r2, #0
	strh r0, [r1, #0]
	bl sub_0800347C
	ldr r2, [pc, #56]
	lsls r0, r0, #24
	lsrs r0, r0, #24
	lsls r1, r0, #5
	subs r1, r1, r0
	lsls r1, r1, #3
	adds r2, #52
	adds r1, r1, r2
	ldr r0, [r1, #0]
	asrs r4, r0, #8
	bl sub_08306E84
	adds r2, r4, #0
	adds r2, #255
	movs r1, #255
	ands r1, r0
	lsls r1, r1, #1
	adds r4, r2, r1
	lsls r0, r4, #8
	movs r1, #0
	bl sub_0830826C
	adds r0, r5, #0
	adds r0, #226
	ldrb r0, [r0, #0]
	b .L083083F6
	lsls r0, r2, #1
	lsls r0, r0, #16
	lsrs r0, r1, #32
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L083083F4:
	subs r0, r1, #1
.L083083F6:
	strh r0, [r5, #26]
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_08308400
	.thumb_func
sub_08308400:
	push {r4, lr}
	sub sp, #4
	adds r3, r0, #0
	movs r2, #0
	movs r0, #11
	strb r0, [r3, #5]
	adds r1, r3, #0
	adds r1, #60
	movs r0, #38
	strb r0, [r1, #0]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	str r2, [r3, #52]
	str r2, [r3, #56]
	movs r0, #128
	str r0, [r3, #64]
	ldr r0, [pc, #144]
	str r0, [r3, #68]
	strh r2, [r3, #26]
	adds r1, #152
	ldr r0, [pc, #140]
	str r0, [r1, #0]
	subs r1, #12
	ldr r0, [pc, #140]
	str r0, [r1, #0]
	bl sub_08306E54
	ldr r4, [pc, #136]
	adds r0, r4, #0
	movs r1, #3
	movs r2, #2
	bl sub_080012F4
	ldr r2, [pc, #128]
	adds r0, r4, #0
	movs r1, #3
	bl sub_08001314
	ldr r1, [pc, #120]
	ldr r0, [sp, #0]
	ands r0, r1
	movs r1, #1
	orrs r0, r1
	ldr r1, [pc, #116]
	ands r0, r1
	movs r1, #128
	lsls r1, r1, #1
	orrs r0, r1
	ldr r1, [pc, #108]
	ands r0, r1
	movs r1, #128
	lsls r1, r1, #9
	orrs r0, r1
	ldr r1, [pc, #104]
	ands r0, r1
	adds r1, #1
	orrs r0, r1
	str r0, [sp, #0]
	adds r0, r4, #0
	movs r1, #3
	mov r2, sp
	bl sub_08001A48
	movs r0, #1
	movs r1, #31
	bl sub_08003F88
	ldr r1, [pc, #80]
	ldr r2, [pc, #80]
	adds r0, r2, #0
	strh r0, [r1, #0]
	movs r2, #128
	lsls r2, r2, #19
	ldrh r0, [r2, #0]
	movs r3, #128
	lsls r3, r3, #4
	adds r1, r3, #0
	orrs r0, r1
	strh r0, [r2, #0]
	adds r0, r4, #0
	movs r1, #3
	movs r2, #0
	movs r3, #0
	bl Bg_DrawLevelScreen
	add sp, #4
	pop {r4}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0xFFFFFE80
	.4byte 0x08309E75
	.4byte 0x083084E1
	.4byte 0x0300398C
	.4byte 0x08268AC0
	.4byte 0xFFFFFF00
	.4byte 0xFFFF00FF
	.4byte 0xFF00FFFF
	.4byte 0x00FFFFFF
	.4byte 0x0400000E
	.4byte 0x00001C81

	.thumb
	.align 1, 0
	.global sub_083084E0
	.thumb_func
sub_083084E0:
	push {r4, r5, r6, lr}
	adds r4, r0, #0
	ldr r5, [r4, #52]
	ldr r6, [r4, #56]
	bl sub_08306E84
	movs r1, #3
	ands r0, r1
	ldrh r1, [r4, #26]
	adds r0, r1, r0
	strh r0, [r4, #26]
	ldr r2, [pc, #84]
	ldr r1, [pc, #84]
	ands r0, r1
	lsls r0, r0, #1
	adds r0, r0, r2
	ldrh r0, [r0, #0]
	lsls r0, r0, #16
	asrs r0, r0, #26
	ldr r1, [r4, #64]
	adds r1, r1, r0
	str r1, [r4, #64]
	movs r0, #128
	negs r0, r0
	cmp r1, r0
	bge .L08308516
	str r0, [r4, #64]
.L08308516:
	ldr r0, [r4, #64]
	movs r1, #160
	lsls r1, r1, #4
	cmp r0, r1
	ble .L08308522
	str r1, [r4, #64]
.L08308522:
	ldr r2, [r4, #52]
	ldr r0, [r4, #64]
	adds r2, r2, r0
	str r2, [r4, #52]
	ldr r3, [r4, #56]
	ldr r0, [r4, #68]
	adds r3, r3, r0
	str r3, [r4, #56]
	ldr r0, [pc, #32]
	asrs r2, r2, #8
	asrs r1, r5, #8
	subs r2, r2, r1
	asrs r3, r3, #8
	asrs r1, r6, #8
	subs r3, r3, r1
	movs r1, #3
	bl sub_08001404
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.4byte 0x083D532C
	.4byte 0x000003FF
	.4byte 0x0300398C
