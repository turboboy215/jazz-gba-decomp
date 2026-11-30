	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_083088F4
	.thumb_func
sub_083088F4:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldr r4, [pc, #28]
	movs r1, #26
	ldrsh r0, [r5, r1]
	ldr r3, [r4, #104]
	subs r3, r3, r0
	adds r0, r4, #0
	movs r1, #3
	movs r2, #2
	bl sub_08001404
	ldr r0, [r4, #104]
	strh r0, [r5, #26]
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x0300398C

	.thumb
	.align 1, 0
	.global sub_0830891C
	.thumb_func
sub_0830891C:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrh r2, [r5, #38]
	movs r1, #38
	ldrsh r0, [r5, r1]
	cmp r0, #0
	ble .L08308954
	ldrh r1, [r5, #40]
	movs r3, #40
	ldrsh r0, [r5, r3]
	cmp r0, #0
	ble .L0830893A
	subs r0, r1, #1
	strh r0, [r5, #40]
	b .L08308954
.L0830893A:
	movs r0, #8
	strh r0, [r5, #40]
	subs r0, r2, #1
	strh r0, [r5, #38]
	movs r1, #12
	subs r1, r1, r0
	lsls r1, r1, #16
	adds r0, r2, #3
	lsls r0, r0, #24
	orrs r0, r1
	ldr r1, [pc, #36]
	lsrs r0, r0, #16
	strh r0, [r1, #0]
.L08308954:
	ldr r4, [pc, #32]
	movs r1, #26
	ldrsh r0, [r5, r1]
	ldr r3, [r4, #104]
	subs r3, r3, r0
	adds r0, r4, #0
	movs r1, #3
	movs r2, #1
	bl sub_08001404
	ldr r0, [r4, #104]
	strh r0, [r5, #26]
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x04000052
	.4byte 0x0300398C

	.thumb
	.align 1, 0
	.global sub_0830897C
	.thumb_func
sub_0830897C:
	push {r4, r5, lr}
	sub sp, #4
	adds r5, r0, #0
	ldrh r1, [r5, #28]
	movs r2, #28
	ldrsh r0, [r5, r2]
	cmp r0, #0
	ble .L08308992
	subs r0, r1, #1
	strh r0, [r5, #28]
	b .L08308A26
.L08308992:
	ldr r4, [pc, #156]
	adds r0, r4, #0
	movs r1, #3
	movs r2, #2
	bl sub_080012F4
	ldr r2, [pc, #148]
	adds r0, r4, #0
	movs r1, #3
	bl sub_08001314
	ldr r1, [pc, #140]
	ldr r0, [sp, #0]
	ands r0, r1
	movs r1, #1
	orrs r0, r1
	ldr r1, [pc, #136]
	ands r0, r1
	movs r1, #128
	lsls r1, r1, #1
	orrs r0, r1
	ldr r1, [pc, #128]
	ands r0, r1
	movs r1, #128
	lsls r1, r1, #9
	orrs r0, r1
	ldr r1, [pc, #124]
	ands r0, r1
	movs r1, #128
	lsls r1, r1, #18
	orrs r0, r1
	str r0, [sp, #0]
	adds r0, r4, #0
	movs r1, #3
	mov r2, sp
	bl sub_08001A48
	ldr r1, [pc, #104]
	ldr r3, [pc, #108]
	adds r0, r3, #0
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
	movs r0, #0
	strh r0, [r5, #26]
	movs r0, #8
	strh r0, [r5, #40]
	movs r0, #12
	strh r0, [r5, #38]
	adds r1, r5, #0
	adds r1, #200
	ldr r0, [pc, #60]
	str r0, [r1, #0]
	ldr r1, [pc, #60]
	ldr r2, [pc, #64]
	adds r0, r2, #0
	strh r0, [r1, #0]
	adds r1, #2
	movs r3, #128
	lsls r3, r3, #5
	adds r0, r3, #0
	strh r0, [r1, #0]
.L08308A26:
	add sp, #4
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x0300398C
	.4byte 0x082539A0
	.4byte 0xFFFFFF00
	.4byte 0xFFFF00FF
	.4byte 0xFF00FFFF
	.4byte 0x00FFFFFF
	.4byte 0x0400000E
	.4byte 0x00001C82
	.4byte 0x0830891D
	.4byte 0x04000050
	.4byte 0x00002448
	.4byte 0x21001C02
	.4byte 0x71502018
	.4byte 0x70D17091
	.4byte 0x31D41C11
	.4byte 0x60084803
	.4byte 0x4803390C
	.4byte 0x20286008
	.4byte 0x47708390
	.4byte 0x08309E75
	.4byte 0x0830897D

	.thumb
	.align 1, 0
	.global sub_08308A84
	.thumb_func
sub_08308A84:
	push {r4, lr}
	adds r4, r0, #0
	ldr r1, [pc, #32]
	movs r0, #1
	bl sub_08001FC8
	movs r0, #1
	bl sub_08001FA0
	ldr r2, [pc, #24]
	ldrh r0, [r2, #0]
	movs r1, #16
	orrs r0, r1
	strh r0, [r2, #0]
	adds r0, r4, #0
	bl sub_08309D50
	pop {r4}
	pop {r0}
	bx r0
	.4byte 0x0300083D
	.4byte 0x04000004
