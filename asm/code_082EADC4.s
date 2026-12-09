	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EADC4
	.thumb_func
sub_082EADC4:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #3
	beq .L082EADF8
	movs r0, #3
	strb r0, [r5, #8]
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006AC
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EADF0
	adds r0, r4, #0
	movs r1, #13
	bl sub_08000680
	b .L082EADF8
.L082EADF0:
	adds r0, r4, #0
	movs r1, #12
	bl sub_08000680
.L082EADF8:
	ldrh r0, [r5, #30]
	adds r0, #1
	strh r0, [r5, #30]
	lsls r0, r0, #16
	asrs r0, r0, #16
	cmp r0, #4
	ble .L082EAE18
	adds r0, r5, #0
	movs r1, #20
	bl sub_082F8A24
	ldr r0, [r5, #96]
	bl sub_082FB9D0
	movs r0, #0
	strh r0, [r5, #30]
.L082EAE18:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_08000794
	cmp r0, #9
	bne .L082EAE30
	adds r0, r4, #0
	bl sub_08000798
	cmp r0, #3
	beq .L082EAE44
.L082EAE30:
	adds r0, r4, #0
	bl sub_08000794
	cmp r0, #10
	bne .L082EAE54
	adds r0, r4, #0
	bl sub_08000798
	cmp r0, #0
	bne .L082EAE54
.L082EAE44:
	adds r0, r5, #0
	movs r1, #18
	bl sub_082F8A24
	ldr r0, [r5, #96]
	bl sub_082FB9D0
	b .L082EAE76
.L082EAE54:
	adds r0, r4, #0
	bl sub_08000794
	cmp r0, #11
	bne .L082EAE76
	adds r0, r4, #0
	bl sub_08000798
	cmp r0, #0
	bne .L082EAE76
	adds r0, r5, #0
	movs r1, #18
	bl sub_082F8A24
	ldr r0, [r5, #96]
	bl sub_082FB9D0
.L082EAE76:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EAE8A
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EA80C
.L082EAE8A:
	adds r0, r5, #0
	bl sub_082EA6B4
	cmp r0, #1
	bne .L082EAEA6
	adds r0, r5, #0
	bl sub_082EA7F8
	cmp r0, #1
	bne .L082EAEA6
	adds r0, r5, #0
	movs r1, #15
	bl sub_082EA80C
.L082EAEA6:
	pop {r4, r5}
	pop {r0}
	bx r0

	.thumb
	.align 1, 0
	.global sub_082EAEAC
	.thumb_func
sub_082EAEAC:
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #8
	beq .L082EAEE0
	movs r0, #8
	strb r0, [r5, #8]
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006AC
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082EAED8
	adds r0, r4, #0
	movs r1, #13
	bl sub_08000680
	b .L082EAEE0
.L082EAED8:
	adds r0, r4, #0
	movs r1, #12
	bl sub_08000680
.L082EAEE0:
	ldrh r0, [r5, #30]
	adds r0, #1
	strh r0, [r5, #30]
	lsls r0, r0, #16
	asrs r0, r0, #16
	cmp r0, #4
	ble .L082EAF00
	adds r0, r5, #0
	movs r1, #20
	bl sub_082F8A24
	ldr r0, [r5, #96]
	bl sub_082FB9D0
	movs r0, #0
	strh r0, [r5, #30]
.L082EAF00:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_08000794
	cmp r0, #10
	bne .L082EAF26
	adds r0, r4, #0
	bl sub_08000798
	cmp r0, #0
	bne .L082EAF26
	adds r0, r5, #0
	movs r1, #27
	bl sub_082F8A24
	ldr r0, [r5, #96]
	bl sub_082FB9D0
.L082EAF26:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EAF3A
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EA80C
.L082EAF3A:
	adds r0, r5, #0
	bl sub_082EA6B4
	cmp r0, #1
	bne .L082EAF56
	adds r0, r5, #0
	bl sub_082EA7F8
	cmp r0, #1
	bne .L082EAF56
	adds r0, r5, #0
	movs r1, #15
	bl sub_082EA80C
.L082EAF56:
	pop {r4, r5}
	pop {r0}
	bx r0

	.thumb
	.align 1, 0
	.global sub_082EAF5C
	.thumb_func
sub_082EAF5C:
	.2byte 0xb530 @ push {r4, r5, lr}
	.2byte 0x1c05 @ adds r5, r0, #0
	.2byte 0x7a28 @ ldrb r0, [r5, #8]
	.2byte 0x2804 @ cmp r0, #4
	.2byte 0xd014 @ beq.n 0x82eaf90
	.2byte 0x2004 @ movs r0, #4
	.2byte 0x7228 @ strb r0, [r5, #8]
	.2byte 0x1c2c @ adds r4, r5, #0
	.2byte 0x3464 @ adds r4, #100
	.2byte 0x1c20 @ adds r0, r4, #0
	.2byte 0xf515, 0xfb9c @ bl 0x80006ac
	.2byte 0x1c28 @ adds r0, r5, #0
	.2byte 0x3030 @ adds r0, #48
	.2byte 0x7800 @ ldrb r0, [r0, #0]
	.2byte 0x2800 @ cmp r0, #0
	.2byte 0xd104 @ bne.n 0x82eaf88
	.2byte 0x1c20 @ adds r0, r4, #0
	.2byte 0x2109 @ movs r1, #9
	.2byte 0xf515, 0xfb7d @ bl 0x8000680
	.2byte 0xe003 @ b.n 0x82eaf90
	.2byte 0x1c20 @ adds r0, r4, #0
	.2byte 0x2108 @ movs r1, #8
	.2byte 0xf515, 0xfb78 @ bl 0x8000680
	.2byte 0x8be8 @ ldrh r0, [r5, #30]
	.2byte 0x3001 @ adds r0, #1
	.2byte 0x83e8 @ strh r0, [r5, #30]
	.2byte 0x0400 @ lsls r0, r0, #16
	.2byte 0x1400 @ asrs r0, r0, #16
	.2byte 0x2804 @ cmp r0, #4
	.2byte 0xdd08 @ ble.n 0x82eafb0
	.2byte 0x1c28 @ adds r0, r5, #0
	.2byte 0x2114 @ movs r1, #20
	.2byte 0xf00d, 0xfd3f @ bl 0x82f8a24
	.2byte 0x6e28 @ ldr r0, [r5, #96]
	.2byte 0xf010, 0xfd12 @ bl 0x82fb9d0
	.2byte 0x2000 @ movs r0, #0
	.2byte 0x83e8 @ strh r0, [r5, #30]
	.2byte 0x1c2c @ adds r4, r5, #0
	.2byte 0x3464 @ adds r4, #100
	.2byte 0x1c20 @ adds r0, r4, #0
	.2byte 0xf515, 0xfbed @ bl 0x8000794
	.2byte 0x2802 @ cmp r0, #2
	.2byte 0xd10f @ bne.n 0x82eafde
	.2byte 0x1c20 @ adds r0, r4, #0
	.2byte 0xf515, 0xfbea @ bl 0x8000798
	.2byte 0x2800 @ cmp r0, #0
	.2byte 0xd10a @ bne.n 0x82eafde
	.2byte 0x4810 @ ldr r0, [pc, #64]
	.2byte 0x8940 @ ldrh r0, [r0, #10]
	.2byte 0x2803 @ cmp r0, #3
	.2byte 0xd106 @ bne.n 0x82eafde
	.2byte 0x1c28 @ adds r0, r5, #0
	.2byte 0x2113 @ movs r1, #19
	.2byte 0xf00d, 0xfd26 @ bl 0x82f8a24
	.2byte 0x6e28 @ ldr r0, [r5, #96]
	.2byte 0xf010, 0xfcf9 @ bl 0x82fb9d0
	.2byte 0x1c20 @ adds r0, r4, #0
	.2byte 0xf515, 0xfb70 @ bl 0x80006c4
	.2byte 0x0600 @ lsls r0, r0, #24
	.2byte 0x2800 @ cmp r0, #0
	.2byte 0xd11e @ bne.n 0x82eb028
	.2byte 0x4908 @ ldr r1, [pc, #32]
	.2byte 0x8948 @ ldrh r0, [r1, #10]
	.2byte 0x2802 @ cmp r0, #2
	.2byte 0xd116 @ bne.n 0x82eb020
	.2byte 0x2003 @ movs r0, #3
	.2byte 0x8148 @ strh r0, [r1, #10]
	.2byte 0x1c28 @ adds r0, r5, #0
	.2byte 0x3030 @ adds r0, #48
	.2byte 0x7800 @ ldrb r0, [r0, #0]
	.2byte 0x2800 @ cmp r0, #0
	.2byte 0xd107 @ bne.n 0x82eb010
	.2byte 0x1c20 @ adds r0, r4, #0
	.2byte 0x210b @ movs r1, #11
	.2byte 0xf515, 0xfb3c @ bl 0x8000680
	.2byte 0xe006 @ b.n 0x82eb018
	.2byte 0x0000 @ movs r0, r0
	.2byte 0x4400 @ add r0, r0
	.2byte 0x0200 @ lsls r0, r0, #8
	.2byte 0x1c20 @ adds r0, r4, #0
	.2byte 0x210a @ movs r1, #10
	.2byte 0xf515, 0xfb34 @ bl 0x8000680
	.2byte 0x1c20 @ adds r0, r4, #0
	.2byte 0xf515, 0xfb47 @ bl 0x80006ac
	.2byte 0xe003 @ b.n 0x82eb028
	.2byte 0x1c28 @ adds r0, r5, #0
	.2byte 0x2101 @ movs r1, #1
	.2byte 0xf7ff, 0xfbf2 @ bl 0x82ea80c
	.2byte 0x1c28 @ adds r0, r5, #0
	.2byte 0xf7ff, 0xfb43 @ bl 0x82ea6b4
	.2byte 0x2801 @ cmp r0, #1
	.2byte 0xd108 @ bne.n 0x82eb044
	.2byte 0x1c28 @ adds r0, r5, #0
	.2byte 0xf7ff, 0xfbe0 @ bl 0x82ea7f8
	.2byte 0x2801 @ cmp r0, #1
	.2byte 0xd103 @ bne.n 0x82eb044
	.2byte 0x1c28 @ adds r0, r5, #0
	.2byte 0x210f @ movs r1, #15
	.2byte 0xf7ff, 0xfbe4 @ bl 0x82ea80c
	.2byte 0xbc30 @ pop {r4, r5}
	.2byte 0xbc01 @ pop {r0}
	.2byte 0x4700 @ bx r0
	.2byte 0x0000
