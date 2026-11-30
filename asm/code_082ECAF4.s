	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082ECAF4
	.thumb_func
sub_082ECAF4:
	push {r4, r5, r6, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #5
	beq .L082ECB2C
	movs r4, #0
	movs r0, #5
	strb r0, [r5, #8]
	adds r6, r5, #0
	adds r6, #100
	adds r0, r6, #0
	bl sub_080006AC
	strh r4, [r5, #30]
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ECB24
	adds r0, r6, #0
	movs r1, #11
	bl sub_08000680
	b .L082ECB2C
.L082ECB24:
	adds r0, r6, #0
	movs r1, #10
	bl sub_08000680
.L082ECB2C:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082ECBB0
	ldrh r0, [r5, #10]
	cmp r0, #0
	bne .L082ECB7C
	adds r0, r5, #0
	movs r1, #15
	bl sub_082F8A24
	ldr r0, [r5, #96]
	bl sub_082FB9D0
	ldrh r0, [r5, #30]
	adds r0, #1
	strh r0, [r5, #30]
	lsls r0, r0, #16
	asrs r0, r0, #16
	cmp r0, #4
	ble .L082ECB62
	movs r0, #1
	strh r0, [r5, #10]
.L082ECB62:
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ECB76
	adds r0, r4, #0
	movs r1, #13
	bl sub_08000680
	b .L082ECBA0
.L082ECB76:
	adds r0, r4, #0
	movs r1, #12
	b .L082ECB9C
.L082ECB7C:
	cmp r0, #1
	bne .L082ECBA8
	movs r0, #2
	strh r0, [r5, #10]
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ECB98
	adds r0, r4, #0
	movs r1, #9
	bl sub_08000680
	b .L082ECBA0
.L082ECB98:
	adds r0, r4, #0
	movs r1, #8
.L082ECB9C:
	bl sub_08000680
.L082ECBA0:
	adds r0, r4, #0
	bl sub_080006AC
	b .L082ECBB0
.L082ECBA8:
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EC254
.L082ECBB0:
	adds r0, r5, #0
	bl sub_082EC1A0
	cmp r0, #1
	bne .L082ECBCC
	adds r0, r5, #0
	bl sub_082EC240
	cmp r0, #1
	bne .L082ECBCC
	adds r0, r5, #0
	movs r1, #15
	bl sub_082EC254
.L082ECBCC:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082ECBD4
	.thumb_func
sub_082ECBD4:
	push {r4, lr}
	adds r4, r0, #0
	ldrb r0, [r4, #8]
	cmp r0, #6
	beq .L082ECC0E
	movs r1, #0
	movs r0, #6
	strb r0, [r4, #8]
	strh r1, [r4, #30]
	adds r0, r4, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ECBFC
	adds r0, r4, #0
	adds r0, #100
	movs r1, #11
	bl sub_08000680
	b .L082ECC06
.L082ECBFC:
	adds r0, r4, #0
	adds r0, #100
	movs r1, #10
	bl sub_08000680
.L082ECC06:
	adds r0, r4, #0
	adds r0, #100
	bl sub_080006AC
.L082ECC0E:
	ldrh r0, [r4, #28]
	adds r0, #1
	strh r0, [r4, #28]
	lsls r0, r0, #16
	asrs r0, r0, #16
	cmp r0, #10
	ble .L082ECC2E
	adds r0, r4, #0
	movs r1, #16
	bl sub_082F8A24
	ldr r0, [r4, #96]
	bl sub_082FB9D0
	movs r0, #0
	strh r0, [r4, #28]
.L082ECC2E:
	ldrh r0, [r4, #30]
	adds r0, #1
	strh r0, [r4, #30]
	adds r0, r4, #0
	adds r0, #100
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082ECC52
	movs r1, #30
	ldrsh r0, [r4, r1]
	cmp r0, #150
	ble .L082ECC52
	adds r0, r4, #0
	movs r1, #1
	bl sub_082EC254
.L082ECC52:
	adds r0, r4, #0
	bl sub_082EC1A0
	cmp r0, #1
	bne .L082ECC6E
	adds r0, r4, #0
	bl sub_082EC240
	cmp r0, #1
	bne .L082ECC6E
	adds r0, r4, #0
	movs r1, #15
	bl sub_082EC254
.L082ECC6E:
	pop {r4}
	pop {r0}
	bx r0

	.thumb
	.align 1, 0
	.global sub_082ECC74
	.thumb_func
sub_082ECC74:
	push {r4, r5, lr}
	sub sp, #12
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #7
	beq .L082ECCAA
	movs r0, #7
	strb r0, [r5, #8]
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006AC
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ECCA2
	adds r0, r4, #0
	movs r1, #21
	bl sub_08000680
	b .L082ECCAA
.L082ECCA2:
	adds r0, r4, #0
	movs r1, #20
	bl sub_08000680
.L082ECCAA:
	ldrh r0, [r5, #28]
	adds r0, #1
	strh r0, [r5, #28]
	lsls r0, r0, #16
	asrs r0, r0, #16
	cmp r0, #4
	ble .L082ECCCA
	adds r0, r5, #0
	movs r1, #17
	bl sub_082F8A24
	ldr r0, [r5, #96]
	bl sub_082FB9D0
	movs r0, #0
	strh r0, [r5, #28]
.L082ECCCA:
	ldr r4, [r5, #64]
	cmp r4, #0
	ble .L082ECCE8
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	movs r2, #32
	negs r2, r2
	str r2, [sp, #0]
	movs r2, #28
	str r2, [sp, #4]
	subs r2, #44
	str r2, [sp, #8]
	adds r2, r4, #0
	movs r3, #44
	b .L082ECD00
.L082ECCE8:
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	movs r3, #30
	negs r3, r3
	movs r2, #32
	negs r2, r2
	str r2, [sp, #0]
	movs r2, #8
	str r2, [sp, #4]
	subs r2, #24
	str r2, [sp, #8]
	adds r2, r4, #0
.L082ECD00:
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082ECD12
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	adds r0, r0, r1
	str r0, [r5, #52]
.L082ECD12:
	ldrh r4, [r5, #10]
	cmp r4, #0
	bne .L082ECD56
	ldr r1, [r5, #68]
	movs r3, #128
	lsls r3, r3, #4
	movs r0, #1
	movs r2, #64
	bl sub_083170B8
	str r0, [r5, #68]
	ldr r1, [r5, #56]
	adds r1, r1, r0
	str r1, [r5, #56]
	cmp r0, #0
	ble .L082ECD92
	ldr r0, [r5, #52]
	movs r2, #0
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082ECD92
	adds r0, r5, #0
	adds r0, #52
	adds r1, r5, #0
	adds r1, #56
	movs r2, #0
	bl sub_08000A70
	str r4, [r5, #68]
	movs r0, #1
	strh r0, [r5, #10]
	b .L082ECD92
.L082ECD56:
	cmp r4, #1
	bne .L082ECD92
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ECD72
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #23
	bl sub_08000680
	b .L082ECD7E
.L082ECD72:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #22
	bl sub_08000680
.L082ECD7E:
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082ECD92
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EC254
.L082ECD92:
	adds r0, r5, #0
	bl sub_082EC1A0
	cmp r0, #1
	bne .L082ECDAE
	adds r0, r5, #0
	bl sub_082EC240
	cmp r0, #1
	bne .L082ECDAE
	adds r0, r5, #0
	movs r1, #15
	bl sub_082EC254
.L082ECDAE:
	add sp, #12
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082ECDB8
	.thumb_func
sub_082ECDB8:
	push {r4, r5, lr}
	sub sp, #12
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #8
	beq .L082ECDEE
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
	bne .L082ECDE6
	adds r0, r4, #0
	movs r1, #7
	bl sub_08000680
	b .L082ECDEE
.L082ECDE6:
	adds r0, r4, #0
	movs r1, #6
	bl sub_08000680
.L082ECDEE:
	ldrh r0, [r5, #10]
	cmp r0, #0
	bne .L082ECE1E
	ldr r1, [r5, #68]
	ldr r0, [r5, #76]
	cmp r1, r0
	bge .L082ECE00
	subs r0, r1, #3
	str r0, [r5, #68]
.L082ECE00:
	ldr r0, [r5, #56]
	ldr r1, [r5, #68]
	adds r0, r0, r1
	str r0, [r5, #56]
	adds r0, r5, #0
	adds r0, #100
	bl sub_08000704
	ldr r0, [pc, #100]
	ldr r1, [r5, #56]
	ldr r0, [r0, #56]
	cmp r1, r0
	bge .L082ECE1E
	movs r0, #1
	strh r0, [r5, #10]
.L082ECE1E:
	ldrh r4, [r5, #10]
	cmp r4, #1
	beq .L082ECE26
	b .L082ECF6E
.L082ECE26:
	ldr r0, [pc, #80]
	ldr r0, [r0, #56]
	ldr r1, [pc, #80]
	adds r0, r0, r1
	ldr r1, [r5, #56]
	cmp r1, r0
	ble .L082ECE8E
	ldr r0, [r5, #52]
	ldr r2, [r5, #68]
	movs r3, #1
	negs r3, r3
	str r3, [sp, #0]
	str r4, [sp, #4]
	bl sub_08000900
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082ECE8E
	ldr r1, [r5, #68]
	ldr r0, [r5, #76]
	cmp r1, r0
	bge .L082ECE56
	subs r0, r1, #3
	str r0, [r5, #68]
.L082ECE56:
	ldr r0, [r5, #56]
	ldr r1, [r5, #68]
	adds r0, r0, r1
	str r0, [r5, #56]
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ECE80
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #7
	bl sub_08000680
	b .L082ECF3A
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
	.2byte 0xce00 @ .raw ldmia r6!, {}
	.2byte 0xffff @ .raw
.L082ECE80:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #6
	bl sub_08000680
	b .L082ECF3A
.L082ECE8E:
	ldr r0, [pc, #24]
	ldr r1, [r5, #52]
	ldr r0, [r0, #52]
	ldr r2, [r5, #72]
	cmp r1, r0
	bge .L082ECEAC
	ldr r1, [r5, #64]
	cmp r1, r2
	bge .L082ECEAC
	movs r3, #128
	lsls r3, r3, #2
	movs r0, #1
	b .L082ECEBA
	movs r5, #12
	lsls r0, r0, #12
.L082ECEAC:
	ldr r1, [r5, #64]
	cmn r1, r2
	ble .L082ECEC2
	movs r0, #1
	negs r0, r0
	movs r3, #128
	lsls r3, r3, #2
.L082ECEBA:
	movs r2, #16
	bl sub_083170B8
	str r0, [r5, #64]
.L082ECEC2:
	ldr r4, [r5, #64]
	cmp r4, #0
	ble .L082ECEE0
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	movs r2, #32
	negs r2, r2
	str r2, [sp, #0]
	movs r2, #28
	str r2, [sp, #4]
	subs r2, #44
	str r2, [sp, #8]
	adds r2, r4, #0
	movs r3, #44
	b .L082ECEF8
.L082ECEE0:
	ldr r0, [r5, #52]
	ldr r1, [r5, #56]
	movs r3, #30
	negs r3, r3
	movs r2, #32
	negs r2, r2
	str r2, [sp, #0]
	movs r2, #8
	str r2, [sp, #4]
	subs r2, #24
	str r2, [sp, #8]
	adds r2, r4, #0
.L082ECEF8:
	bl sub_08000990
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082ECF0E
	adds r0, r5, #0
	movs r1, #7
	bl sub_082EC254
	movs r0, #0
	str r0, [r5, #64]
.L082ECF0E:
	ldr r0, [r5, #52]
	ldr r1, [r5, #64]
	adds r0, r0, r1
	str r0, [r5, #52]
	adds r0, r5, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ECF2E
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #5
	bl sub_08000680
	b .L082ECF3A
.L082ECF2E:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #4
	bl sub_08000680
.L082ECF3A:
	adds r0, r4, #0
	bl sub_08000704
	ldr r3, [pc, #80]
	ldr r2, [r3, #52]
	ldr r4, [pc, #80]
	adds r0, r2, r4
	ldr r1, [r5, #52]
	cmp r1, r0
	ble .L082ECF6E
	movs r4, #240
	lsls r4, r4, #6
	adds r0, r2, r4
	cmp r1, r0
	bge .L082ECF6E
	ldr r0, [r3, #56]
	movs r1, #160
	lsls r1, r1, #4
	adds r0, r0, r1
	ldr r1, [r5, #56]
	cmp r1, r0
	bge .L082ECF6E
	adds r0, r5, #0
	movs r1, #7
	bl sub_082EC254
.L082ECF6E:
	adds r0, r5, #0
	bl sub_082EC1A0
	cmp r0, #1
	bne .L082ECF8A
	adds r0, r5, #0
	bl sub_082EC240
	cmp r0, #1
	bne .L082ECF8A
	adds r0, r5, #0
	movs r1, #15
	bl sub_082EC254
.L082ECF8A:
	add sp, #12
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x0300250C
	.4byte 0xFFFFC400

	.thumb
	.align 1, 0
	.global sub_082ECF9C
	.thumb_func
sub_082ECF9C:
	push {r4, r5, r6, r7, lr}
	adds r7, r0, #0
	ldrb r0, [r7, #8]
	cmp r0, #15
	beq .L082ED04A
	ldrb r0, [r7, #7]
	movs r5, #0
	strb r0, [r7, #8]
	adds r4, r7, #0
	adds r4, #100
	adds r0, r4, #0
	bl sub_080006AC
	adds r0, r7, #0
	adds r0, #47
	strb r5, [r0, #0]
	subs r0, #1
	strb r5, [r0, #0]
	ldr r1, [pc, #160]
	adds r0, r4, #0
	bl sub_0800075C
	ldr r0, [r7, #52]
	ldr r1, [r7, #56]
	movs r2, #0
	bl sub_083081B0
	ldr r0, [r7, #52]
	movs r4, #160
	lsls r4, r4, #4
	adds r0, r0, r4
	ldr r1, [r7, #56]
	adds r1, r1, r4
	movs r2, #15
	bl sub_083081B0
	ldr r0, [r7, #52]
	ldr r1, [pc, #128]
	adds r0, r0, r1
	ldr r1, [r7, #56]
	ldr r6, [pc, #124]
	adds r1, r1, r6
	movs r2, #30
	bl sub_083081B0
	ldr r0, [r7, #52]
	movs r2, #160
	lsls r2, r2, #5
	adds r0, r0, r2
	ldr r1, [r7, #56]
	movs r2, #240
	lsls r2, r2, #4
	adds r1, r1, r2
	movs r2, #45
	bl sub_083081B0
	ldr r0, [r7, #52]
	movs r1, #160
	lsls r1, r1, #3
	adds r0, r0, r1
	ldr r1, [r7, #56]
	ldr r2, [pc, #80]
	adds r1, r1, r2
	movs r2, #60
	bl sub_083081B0
	ldr r0, [r7, #52]
	ldr r1, [r7, #56]
	movs r2, #75
	bl sub_083081B0
	ldr r0, [r7, #52]
	adds r0, r0, r4
	ldr r1, [r7, #56]
	adds r1, r1, r4
	movs r2, #90
	bl sub_083081B0
	ldr r0, [r7, #52]
	ldr r1, [pc, #44]
	adds r0, r0, r1
	ldr r1, [r7, #56]
	adds r1, r1, r6
	movs r2, #105
	bl sub_083081B0
	strh r5, [r7, #30]
.L082ED04A:
	adds r0, r7, #0
	adds r0, #48
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082ED070
	adds r4, r7, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #1
	bl sub_08000680
	b .L082ED07C
	movs r0, r0
	.2byte 0xffff @ .raw
	movs r0, r0
	.2byte 0xf100, 0xffff @ bl 0x83ee06a
	.2byte 0xe700 @ b.n 0x82ece70
	.2byte 0xffff @ .raw
.L082ED070:
	adds r4, r7, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #0
	bl sub_08000680
.L082ED07C:
	adds r0, r4, #0
	bl sub_08000704
	ldrh r0, [r7, #30]
	adds r0, #1
	strh r0, [r7, #30]
	adds r0, r4, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082ED0A2
	movs r2, #30
	ldrsh r0, [r7, r2]
	cmp r0, #60
	ble .L082ED0A2
	adds r0, r7, #0
	bl sub_082EA2C0
.L082ED0A2:
	pop {r4, r5, r6, r7}
	pop {r0}
	bx r0
