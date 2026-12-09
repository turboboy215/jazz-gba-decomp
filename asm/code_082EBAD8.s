	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EBAD8
	.thumb_func
sub_082EBAD8:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #5
	beq .L082EBAF4
	movs r0, #5
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
	ldr r1, [pc, #40]
	movs r0, #10
	strb r0, [r1, #0]
.L082EBAF4:
	ldr r1, [pc, #32]
	ldrb r0, [r1, #0]
	cmp r0, #0
	beq .L082EBB30
	subs r0, #1
	strb r0, [r1, #0]
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EBB1C
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #12
	bl sub_08000680
	b .L082EBB28
	movs r5, #8
	lsls r0, r0, #12
.L082EBB1C:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #11
	bl sub_08000680
.L082EBB28:
	adds r0, r4, #0
	bl sub_080006AC
	b .L082EBBCC
.L082EBB30:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EBB48
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #1
	bl sub_08000680
	b .L082EBB54
.L082EBB48:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #0
	bl sub_08000680
.L082EBB54:
	adds r0, r4, #0
	bl sub_08000704
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EBB8A
	movs r0, #23
	bl sub_0831683C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EBB72
	movs r0, #23
	bl sub_083189D0
.L082EBB72:
	ldrh r1, [r5, #32]
	movs r2, #32
	ldrsh r0, [r5, r2]
	cmp r0, #0
	ble .L082EBB82
	subs r0, r1, #1
	strh r0, [r5, #32]
	b .L082EBB8A
.L082EBB82:
	adds r0, r5, #0
	movs r1, #8
	bl sub_082EB4E0
.L082EBB8A:
	adds r0, r4, #0
	bl sub_08000798
	cmp r0, #0
	bne .L082EBB9A
	ldr r0, [r5, #96]
	bl sub_082FB9D0
.L082EBB9A:
	adds r0, r4, #0
	bl sub_08000794
	cmp r0, #5
	bne .L082EBBA8
	bl sub_08316FF8
.L082EBBA8:
	adds r0, r5, #0
	bl sub_082EB3A8
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EBBCC
	adds r0, r5, #0
	bl sub_082EB478
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EBBCC
	adds r0, r5, #0
	movs r1, #7
	bl sub_082EB4E0
.L082EBBCC:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
