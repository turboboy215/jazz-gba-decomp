	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EE4A4
	.thumb_func
sub_082EE4A4:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #4
	beq .L082EE4C2
	ldrb r0, [r5, #7]
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
	adds r0, r5, #0
	movs r1, #10
	bl sub_082F8A24
.L082EE4C2:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_08000794
	cmp r0, #3
	bne .L082EE4E0
	adds r0, r4, #0
	bl sub_08000798
	cmp r0, #0
	bne .L082EE4E0
	ldr r0, [r5, #96]
	bl sub_082FB9D0
.L082EE4E0:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EE4F4
	adds r0, r4, #0
	movs r1, #9
	bl sub_08000680
	b .L082EE4FC
.L082EE4F4:
	adds r0, r4, #0
	movs r1, #8
	bl sub_08000680
.L082EE4FC:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EE510
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EDE68
.L082EE510:
	adds r0, r5, #0
	bl sub_082EDD64
	cmp r0, #1
	bne .L082EE530
	adds r0, r5, #0
	bl sub_082EDE34
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EE530
	adds r0, r5, #0
	movs r1, #8
	bl sub_082EDE68
.L082EE530:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082EE538
	.thumb_func
sub_082EE538:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #5
	beq .L082EE55A
	ldrb r0, [r5, #7]
	movs r4, #0
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
	strh r4, [r5, #30]
	adds r0, r5, #0
	movs r1, #11
	bl sub_082F8A24
.L082EE55A:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_08000794
	cmp r0, #1
	bne .L082EE578
	adds r0, r4, #0
	bl sub_08000798
	cmp r0, #0
	bne .L082EE578
	ldr r0, [r5, #96]
	bl sub_082FB9D0
.L082EE578:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EE58C
	adds r0, r4, #0
	movs r1, #11
	bl sub_08000680
	b .L082EE594
.L082EE58C:
	adds r0, r4, #0
	movs r1, #10
	bl sub_08000680
.L082EE594:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EE5C4
	ldrh r0, [r5, #30]
	adds r0, #1
	strh r0, [r5, #30]
	lsls r0, r0, #16
	asrs r0, r0, #16
	cmp r0, #7
	ble .L082EE5B8
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EDE68
	b .L082EE5C4
.L082EE5B8:
	ldr r0, [r5, #96]
	bl sub_082FB9D0
	adds r0, r4, #0
	bl sub_080006AC
.L082EE5C4:
	adds r0, r5, #0
	bl sub_082EDD64
	cmp r0, #1
	bne .L082EE5E4
	adds r0, r5, #0
	bl sub_082EDE34
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EE5E4
	adds r0, r5, #0
	movs r1, #8
	bl sub_082EDE68
.L082EE5E4:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
