	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_083098F8
	.thumb_func
sub_083098F8:
	push {r4, r5, r6, lr}
	adds r5, r0, #0
	adds r0, #226
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L0830992A
	ldr r0, [pc, #20]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	ble .L08309920
	adds r0, r5, #0
	adds r0, #100
	movs r1, #1
	bl sub_08000680
	b .L0830992A
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L08309920:
	adds r0, r5, #0
	adds r0, #100
	movs r1, #0
	bl sub_08000680
.L0830992A:
	adds r0, r5, #0
	adds r0, #226
	adds r6, r0, #0
	adds r4, r5, #0
	adds r4, #100
	ldrb r0, [r6, #0]
	cmp r0, #1
	bne .L0830995C
	ldr r0, [pc, #20]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	ble .L08309954
	adds r0, r4, #0
	movs r1, #3
	bl sub_08000680
	b .L0830995C
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L08309954:
	adds r0, r4, #0
	movs r1, #2
	bl sub_08000680
.L0830995C:
	ldrb r0, [r6, #0]
	cmp r0, #2
	bne .L08309984
	ldr r0, [pc, #20]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	ble .L0830997C
	adds r0, r4, #0
	movs r1, #5
	bl sub_08000680
	b .L08309984
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L0830997C:
	adds r0, r4, #0
	movs r1, #4
	bl sub_08000680
.L08309984:
	ldrb r0, [r6, #0]
	cmp r0, #3
	bne .L083099AC
	ldr r0, [pc, #20]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	ble .L083099A4
	adds r0, r4, #0
	movs r1, #7
	bl sub_08000680
	b .L083099AC
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L083099A4:
	adds r0, r4, #0
	movs r1, #6
	bl sub_08000680
.L083099AC:
	ldrb r6, [r6, #0]
	cmp r6, #4
	bne .L083099D4
	ldr r0, [pc, #20]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	ble .L083099CC
	adds r0, r4, #0
	movs r1, #9
	bl sub_08000680
	b .L083099D4
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L083099CC:
	adds r0, r4, #0
	movs r1, #8
	bl sub_08000680
.L083099D4:
	adds r0, r4, #0
	bl sub_08000704
	ldr r1, [r5, #52]
	asrs r1, r1, #8
	ldr r2, [r5, #56]
	asrs r2, r2, #8
	adds r0, r4, #0
	bl sub_083020A8
	lsls r0, r0, #24
	cmp r0, #0
	bne .L083099FE
	adds r0, r5, #0
	adds r0, #224
	ldrh r0, [r0, #0]
	bl sub_08316920
	adds r0, r5, #0
	bl sub_08309D50
.L083099FE:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
