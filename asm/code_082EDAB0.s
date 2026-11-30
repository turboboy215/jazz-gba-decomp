	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EDAB0
	.thumb_func
sub_082EDAB0:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #5
	beq .L082EDAE0
	ldrb r0, [r5, #7]
	movs r4, #0
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
	strh r4, [r5, #26]
	strh r4, [r5, #30]
	adds r0, r5, #0
	movs r1, #1
	bl sub_082F8A24
	ldr r0, [r5, #96]
	bl sub_082FB9D0
	movs r0, #19
	bl sub_083189D0
.L082EDAE0:
	ldr r0, [pc, #16]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	bge .L082EDAF8
	adds r1, r5, #0
	adds r1, #48
	movs r0, #1
	b .L082EDAFE
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L082EDAF8:
	adds r1, r5, #0
	adds r1, #48
	movs r0, #0
.L082EDAFE:
	strb r0, [r1, #0]
	ldrb r0, [r1, #0]
	cmp r0, #0
	bne .L082EDB14
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #3
	bl sub_08000680
	b .L082EDB20
.L082EDB14:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #2
	bl sub_08000680
.L082EDB20:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EDB34
	adds r0, r5, #0
	movs r1, #1
	bl sub_082ED38C
.L082EDB34:
	adds r0, r5, #0
	bl sub_082ED2D0
	cmp r0, #1
	bne .L082EDB50
	adds r0, r5, #0
	bl sub_082ED378
	cmp r0, #1
	bne .L082EDB50
	adds r0, r5, #0
	movs r1, #7
	bl sub_082ED38C
.L082EDB50:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082EDB58
	.thumb_func
sub_082EDB58:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #4
	beq .L082EDB72
	ldrb r0, [r5, #7]
	movs r4, #0
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
	strh r4, [r5, #28]
.L082EDB72:
	ldr r0, [pc, #16]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	bge .L082EDB88
	adds r1, r5, #0
	adds r1, #48
	movs r0, #1
	b .L082EDB8E
	movs r5, #12
	lsls r0, r0, #12
.L082EDB88:
	adds r1, r5, #0
	adds r1, #48
	movs r0, #0
.L082EDB8E:
	strb r0, [r1, #0]
	ldrb r0, [r1, #0]
	cmp r0, #0
	bne .L082EDBA4
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #11
	bl sub_08000680
	b .L082EDBB0
.L082EDBA4:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #10
	bl sub_08000680
.L082EDBB0:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EDBC4
	adds r0, r5, #0
	movs r1, #1
	bl sub_082ED38C
.L082EDBC4:
	adds r0, r4, #0
	bl sub_08000794
	cmp r0, #5
	bne .L082EDBE6
	adds r0, r4, #0
	bl sub_08000798
	cmp r0, #0
	bne .L082EDBE6
	adds r0, r5, #0
	movs r1, #4
	bl sub_082F8A24
	ldr r0, [r5, #96]
	bl sub_082FB9D0
.L082EDBE6:
	adds r0, r5, #0
	bl sub_082ED2D0
	cmp r0, #1
	bne .L082EDC02
	adds r0, r5, #0
	bl sub_082ED378
	cmp r0, #1
	bne .L082EDC02
	adds r0, r5, #0
	movs r1, #7
	bl sub_082ED38C
.L082EDC02:
	pop {r4, r5}
	pop {r0}
	bx r0

	.thumb
	.align 1, 0
	.global sub_082EDC08
	.thumb_func
sub_082EDC08:
	push {r4, r5, r6, lr}
	adds r6, r0, #0
	ldrb r0, [r6, #8]
	cmp r0, #7
	beq .L082EDC42
	ldrb r0, [r6, #7]
	movs r4, #0
	strb r0, [r6, #8]
	adds r5, r6, #0
	adds r5, #100
	adds r0, r5, #0
	bl sub_080006AC
	adds r0, r6, #0
	adds r0, #47
	strb r4, [r0, #0]
	subs r0, #1
	strb r4, [r0, #0]
	ldr r1, [pc, #44]
	adds r0, r5, #0
	bl sub_0800075C
	movs r0, #42
	bl sub_083189D0
	adds r1, r6, #0
	adds r1, #224
	movs r0, #255
	strh r0, [r1, #0]
.L082EDC42:
	adds r0, r6, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EDC60
	adds r4, r6, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #1
	bl sub_08000680
	b .L082EDC6C
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
.L082EDC60:
	adds r4, r6, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #0
	bl sub_08000680
.L082EDC6C:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EDC7E
	adds r0, r6, #0
	bl sub_082EA2C0
.L082EDC7E:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
