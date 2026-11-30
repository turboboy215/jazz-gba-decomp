	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EA1A0
	.thumb_func
sub_082EA1A0:
	push {r4, r5, r6, lr}
	adds r6, r0, #0
	ldrb r0, [r6, #8]
	cmp r0, #15
	beq .L082EA224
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
	ldr r1, [pc, #116]
	adds r0, r5, #0
	bl sub_0800075C
	ldr r0, [r6, #52]
	ldr r1, [r6, #56]
	movs r2, #0
	bl sub_083081B0
	ldr r0, [r6, #52]
	movs r1, #160
	lsls r1, r1, #3
	adds r0, r0, r1
	ldr r1, [r6, #56]
	movs r2, #160
	lsls r2, r2, #4
	adds r1, r1, r2
	movs r2, #15
	bl sub_083081B0
	ldr r0, [r6, #52]
	ldr r1, [pc, #80]
	adds r0, r0, r1
	ldr r1, [r6, #56]
	ldr r2, [pc, #76]
	adds r1, r1, r2
	movs r2, #30
	bl sub_083081B0
	ldr r0, [r6, #52]
	movs r4, #144
	lsls r4, r4, #4
	adds r0, r0, r4
	ldr r1, [r6, #56]
	movs r2, #240
	lsls r2, r2, #4
	adds r1, r1, r2
	movs r2, #45
	bl sub_083081B0
	ldr r0, [r6, #52]
	adds r0, r0, r4
	ldr r1, [r6, #56]
	ldr r2, [pc, #44]
	adds r1, r1, r2
	movs r2, #60
	bl sub_083081B0
.L082EA224:
	adds r0, r6, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EA24C
	adds r4, r6, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #1
	bl sub_08000680
	b .L082EA258
	.2byte 0xffff @ .raw
	movs r0, r0
	.2byte 0xfb00 @ .raw
	.2byte 0xffff @ .raw
	.2byte 0xe700 @ b.n 0x82ea048
	.2byte 0xffff @ .raw
	.2byte 0xf100, 0xffff @ bl 0x83eb24a
.L082EA24C:
	adds r4, r6, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #0
	bl sub_08000680
.L082EA258:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EA270
	adds r0, r6, #0
	bl sub_082EA2C0
	ldr r0, [pc, #12]
	bl sub_0831638C
.L082EA270:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x082FC651

	.thumb
	.align 1, 0
	.global sub_082EA27C
	.thumb_func
sub_082EA27C:
	movs r1, #0
	movs r2, #0
	movs r3, #1
	ldr r0, [pc, #20]
.L082EA284:
	strb r3, [r0, #5]
	strb r2, [r0, #1]
	strb r2, [r0, #4]
	strb r1, [r0, #0]
	adds r0, #248
	adds r1, #1
	cmp r1, #8
	bne .L082EA284
	bx lr
	.2byte 0x0000
	.4byte 0x02004400

	.thumb
	.align 1, 0
	.global sub_082EA29C
	.thumb_func
sub_082EA29C:
	.2byte 0x1c03 @ adds r3, r0, #0
	.2byte 0x2200 @ movs r2, #0
	.2byte 0x4903 @ ldr r1, [pc, #12]
	.2byte 0x7848 @ ldrb r0, [r1, #1]
	.2byte 0x2800 @ cmp r0, #0
	.2byte 0xd105 @ bne.n 0x82ea2b4
	.2byte 0x6019 @ str r1, [r3, #0]
	.2byte 0x2001 @ movs r0, #1
	.2byte 0xe007 @ b.n 0x82ea2be
	.2byte 0x0000 @ movs r0, r0
	.2byte 0x4400 @ add r0, r0
	.2byte 0x0200 @ lsls r0, r0, #8
	.2byte 0x31f8 @ adds r1, #248
	.2byte 0x3201 @ adds r2, #1
	.2byte 0x2a08 @ cmp r2, #8
	.2byte 0xd1f2 @ bne.n 0x82ea2a2
	.2byte 0x2000 @ movs r0, #0
	.2byte 0x4770 @ bx lr
