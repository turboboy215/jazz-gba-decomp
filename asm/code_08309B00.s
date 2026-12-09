	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08309B00
	.thumb_func
sub_08309B00:
	push {r4, lr}
	adds r3, r0, #0
	ldrh r1, [r3, #26]
	movs r2, #26
	ldrsh r0, [r3, r2]
	cmp r0, #0
	ble .L08309B14
	subs r0, r1, #1
	strh r0, [r3, #26]
	b .L08309B52
.L08309B14:
	ldrh r2, [r3, #28]
	adds r1, r2, #0
	adds r1, #8
	lsls r1, r1, #16
	movs r0, #8
	subs r0, r0, r2
	lsls r0, r0, #24
	orrs r0, r1
	ldr r2, [pc, #48]
	movs r4, #137
	lsls r4, r4, #6
	adds r1, r4, #0
	strh r1, [r2, #0]
	ldr r1, [pc, #44]
	lsrs r0, r0, #16
	strh r0, [r1, #0]
	ldrh r0, [r3, #28]
	subs r0, #1
	movs r2, #0
	strh r0, [r3, #28]
	lsls r0, r0, #16
	cmp r0, #0
	bgt .L08309B52
	adds r0, r3, #0
	adds r0, #200
	ldr r1, [pc, #24]
	str r1, [r0, #0]
	movs r0, #7
	strh r0, [r3, #30]
	strh r2, [r3, #32]
	strh r2, [r3, #28]
.L08309B52:
	pop {r4}
	pop {r0}
	bx r0
	.4byte 0x04000050
	.4byte 0x04000052
	.4byte 0x08309AA9
	.4byte 0x20001C02
	.4byte 0x70907150
	.4byte 0x1C1170D0
	.4byte 0x480531D4
	.4byte 0x390C6008
	.4byte 0x60084804
	.4byte 0x83502028
	.4byte 0x83902008
	.4byte 0x00004770
	.4byte 0x08309E75
	.4byte 0x08309B01
