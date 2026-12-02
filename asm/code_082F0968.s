	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082F0968
	.thumb_func
sub_082F0968:
	push {r4, lr}
	adds r4, r0, #0
	adds r0, #216
	ldr r0, [r0, #0]
	subs r0, #1
	cmp r0, #41
	bls .L082F0978
	b .L082F0B54
.L082F0978:
	lsls r0, r0, #2
	ldr r1, [pc, #8]
	adds r0, r0, r1
	ldr r0, [r0, #0]
	mov pc, r0
	movs r0, r0
	str r0, [r6, #76]
	lsrs r5, r7, #32
	ldrb r0, [r4, #7]
	cmp r0, #0
	beq .L082F0996
	adds r0, r4, #0
	movs r1, #0
	bl sub_082F0880
.L082F0996:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #0
	bne .L082F09A6
	b .L082F0B4C
.L082F09A6:
	adds r0, r4, #0
	movs r1, #0
	b .L082F0B48
	ldrb r0, [r4, #7]
	cmp r0, #1
	beq .L082F09BA
	adds r0, r4, #0
	movs r1, #1
	bl sub_082F0880
.L082F09BA:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #1
	bne .L082F09CA
	b .L082F0B4C
.L082F09CA:
	adds r0, r4, #0
	movs r1, #1
	b .L082F0B48
	ldrb r0, [r4, #7]
	cmp r0, #2
	beq .L082F09DE
	adds r0, r4, #0
	movs r1, #2
	bl sub_082F0880
.L082F09DE:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #2
	bne .L082F09EE
	b .L082F0B4C
.L082F09EE:
	adds r0, r4, #0
	movs r1, #2
	b .L082F0B48
	ldrb r0, [r4, #7]
	cmp r0, #3
	beq .L082F0A02
	adds r0, r4, #0
	movs r1, #3
	bl sub_082F0880
.L082F0A02:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #3
	bne .L082F0A12
	b .L082F0B4C
.L082F0A12:
	adds r0, r4, #0
	movs r1, #3
	b .L082F0B48
	ldrb r0, [r4, #7]
	cmp r0, #4
	beq .L082F0A26
	adds r0, r4, #0
	movs r1, #4
	bl sub_082F0880
.L082F0A26:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #4
	bne .L082F0A36
	b .L082F0B4C
.L082F0A36:
	adds r0, r4, #0
	movs r1, #4
	b .L082F0B48
	ldrb r0, [r4, #7]
	cmp r0, #5
	beq .L082F0A4A
	adds r0, r4, #0
	movs r1, #5
	bl sub_082F0880
.L082F0A4A:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #5
	beq .L082F0B4C
	adds r0, r4, #0
	movs r1, #5
	b .L082F0B48
	ldrb r0, [r4, #7]
	cmp r0, #6
	beq .L082F0A6C
	adds r0, r4, #0
	movs r1, #6
	bl sub_082F0880
.L082F0A6C:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #6
	beq .L082F0B4C
	adds r0, r4, #0
	movs r1, #6
	b .L082F0B48
	ldrb r0, [r4, #7]
	cmp r0, #7
	beq .L082F0A8E
	adds r0, r4, #0
	movs r1, #7
	bl sub_082F0880
.L082F0A8E:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #7
	beq .L082F0B4C
	adds r0, r4, #0
	movs r1, #7
	b .L082F0B48
	ldrb r0, [r4, #7]
	cmp r0, #8
	beq .L082F0AB0
	adds r0, r4, #0
	movs r1, #8
	bl sub_082F0880
.L082F0AB0:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #8
	beq .L082F0B4C
	adds r0, r4, #0
	movs r1, #8
	b .L082F0B48
	ldrb r0, [r4, #7]
	cmp r0, #14
	beq .L082F0AD2
	adds r0, r4, #0
	movs r1, #14
	bl sub_082F0880
.L082F0AD2:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #14
	beq .L082F0B4C
	adds r0, r4, #0
	movs r1, #14
	b .L082F0B48
	ldrb r0, [r4, #7]
	cmp r0, #15
	beq .L082F0B54
	adds r0, r4, #0
	movs r1, #15
	bl sub_082F0880
	b .L082F0B54
	ldrb r0, [r4, #7]
	cmp r0, #16
	beq .L082F0B54
	adds r0, r4, #0
	movs r1, #16
	bl sub_082F0880
	b .L082F0B54
	ldrb r0, [r4, #7]
	cmp r0, #9
	beq .L082F0B14
	adds r0, r4, #0
	movs r1, #9
	bl sub_082F0880
.L082F0B14:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #9
	beq .L082F0B4C
	adds r0, r4, #0
	movs r1, #9
	b .L082F0B48
	ldrb r0, [r4, #7]
	cmp r0, #13
	beq .L082F0B36
	adds r0, r4, #0
	movs r1, #13
	bl sub_082F0880
.L082F0B36:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #1
	b .L082F0B52
	ldrb r0, [r4, #7]
	cmp r0, #13
	beq .L082F0B4C
	adds r0, r4, #0
	movs r1, #13
.L082F0B48:
	bl sub_082F0880
.L082F0B4C:
	adds r1, r4, #0
	adds r1, #48
	movs r0, #0
.L082F0B52:
	strb r0, [r1, #0]
.L082F0B54:
	pop {r4}
	pop {r0}
	bx r0
	.2byte 0x0000

	.thumb
	.align 1, 0
	.global sub_082F0B5C
	.thumb_func
sub_082F0B5C:
	push {r4, r5, r6, lr}
	adds r6, r0, #0
	movs r1, #7
	bl sub_082F8A24
	movs r2, #0
	movs r4, #1
	strb r4, [r6, #5]
	movs r0, #8
	strb r0, [r6, #6]
	adds r0, r6, #0
	adds r0, #46
	strb r4, [r0, #0]
	adds r0, #1
.L082F0B78:
	strb r4, [r0, #0]
	adds r0, #33
	movs r5, #0
	strh r2, [r0, #0]
	adds r1, r6, #0
	adds r1, #82
	ldr r0, [pc, #104]
	strh r0, [r1, #0]
	subs r1, #22
	movs r0, #50
	strb r0, [r1, #0]
	str r2, [r6, #68]
	movs r0, #128
	str r0, [r6, #64]
	movs r0, #128
	lsls r0, r0, #3
	str r0, [r6, #72]
	movs r0, #128
	lsls r0, r0, #4
	str r0, [r6, #76]
	adds r0, r6, #0
	bl sub_08306E28
	adds r1, r6, #0
	adds r1, #84
	movs r0, #220
	strh r0, [r1, #0]
	adds r0, r6, #0
	adds r0, #87
	strb r5, [r0, #0]
	adds r0, #1
	strb r4, [r0, #0]
	subs r0, #2
	strb r5, [r0, #0]
.L082F0BBC:
	movs r1, #0
	movs r2, #0
	subs r0, #60
.L082F0BC2:
	strh r2, [r0, #0]
	adds r0, #2
	adds r1, #1
	cmp r1, #5
	bls .L082F0BC2
	adds r0, r6, #0
	adds r0, #227
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F0BF8
	adds r1, r6, #0
	adds r1, #48
	movs r0, #1
	strb r0, [r1, #0]
	adds r4, r6, #0
	adds r4, #100
	ldr r1, [pc, #16]
	adds r0, r4, #0
	movs r2, #30
	movs r3, #0
	bl sub_080002E0
	b .L082F0C10
	.2byte 0xfff0 @ .raw
	movs r0, r0
	bvs .L082F0B78
	lsrs r0, r3, #32
.L082F0BF8:
	adds r1, r6, #0
	adds r1, #48
	movs r0, #0
	strb r0, [r1, #0]
	adds r4, r6, #0
	adds r4, #100
	ldr r1, [pc, #48]
	adds r0, r4, #0
	movs r2, #31
	movs r3, #0
	bl sub_080002E0
.L082F0C10:
	adds r0, r6, #0
	adds r0, #228
	ldrb r1, [r0, #0]
	adds r5, r0, #0
	cmp r1, #0
	bne .L082F0C4A
	adds r0, r6, #0
	movs r1, #15
	bl sub_082F0880
	ldr r0, [pc, #20]
	ldr r0, [r0, #0]
	cmp r0, #7
	bne .L082F0C40
	adds r0, r4, #0
	movs r1, #1
	movs r2, #5
	bl sub_0800073C
	b .L082F0C4A
	bvs .L082F0BBC
	lsrs r0, r3, #32
	subs r7, #12
	lsls r0, r0, #12
.L082F0C40:
	adds r0, r4, #0
	movs r1, #1
	movs r2, #3
	bl sub_0800073C
.L082F0C4A:
	ldrb r0, [r5, #0]
	cmp r0, #1
	bne .L082F0C7A
	adds r0, r6, #0
	movs r1, #15
	bl sub_082F0880
	ldr r0, [pc, #16]
	ldr r0, [r0, #0]
	cmp r0, #7
	bne .L082F0C70
	adds r0, r4, #0
	movs r1, #1
	movs r2, #5
	bl sub_0800073C
	b .L082F0C7A
	subs r7, #12
	lsls r0, r0, #12
.L082F0C70:
	adds r0, r4, #0
	movs r1, #1
	movs r2, #4
	bl sub_0800073C
.L082F0C7A:
	ldrb r5, [r5, #0]
	cmp r5, #2
	bne .L082F0CAA
	adds r0, r6, #0
	movs r1, #15
	bl sub_082F0880
	ldr r0, [pc, #16]
	ldr r0, [r0, #0]
	cmp r0, #7
	bne .L082F0CA0
	adds r0, r4, #0
	movs r1, #1
	movs r2, #5
	bl sub_0800073C
	b .L082F0CAA
	subs r7, #12
	lsls r0, r0, #12
.L082F0CA0:
	adds r0, r4, #0
	movs r1, #1
	movs r2, #5
	bl sub_0800073C
.L082F0CAA:
	adds r0, r6, #0
	adds r0, #226
	ldrb r0, [r0, #0]
	cmp r0, #0
	bne .L082F0CBC
	adds r0, r6, #0
	movs r1, #15
	bl sub_082F0880
.L082F0CBC:
	adds r1, r6, #0
	adds r1, #229
	ldrb r0, [r1, #0]
	cmp r0, #0
	beq .L082F0CCA
	subs r1, #139
	b .L082F0D08
.L082F0CCA:
	ldr r0, [pc, #16]
	ldrb r0, [r0, #0]
	cmp r0, #1
	beq .L082F0CF2
	cmp r0, #1
	bgt .L082F0CE0
	cmp r0, #0
	beq .L082F0CEA
	b .L082F0D0A
	strb r6, [r4, #21]
	lsls r0, r0, #8
.L082F0CE0:
	cmp r0, #2
	beq .L082F0CFA
	cmp r0, #3
	beq .L082F0D02
	b .L082F0D0A
.L082F0CEA:
	adds r1, r6, #0
	adds r1, #90
	movs r0, #15
	b .L082F0D08
.L082F0CF2:
	adds r1, r6, #0
	adds r1, #90
	movs r0, #25
	b .L082F0D08
.L082F0CFA:
	adds r1, r6, #0
	adds r1, #90
	movs r0, #35
	b .L082F0D08
.L082F0D02:
	adds r1, r6, #0
	adds r1, #90
	movs r0, #45
.L082F0D08:
	strh r0, [r1, #0]
.L082F0D0A:
	bl sub_082F05A0
	bl sub_082F05D0
	movs r1, #127
	ands r0, r1
	strh r0, [r6, #36]
	adds r1, r6, #0
	adds r1, #220
	ldr r0, [pc, #12]
	str r0, [r1, #0]
	movs r0, #255
	strb r0, [r6, #8]
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x082F0969

	.thumb
	.align 1, 0
	.global sub_082F0D30
	.thumb_func
sub_082F0D30:
	push {r4, r5, lr}
	adds r4, r0, #0
	ldrb r0, [r4, #8]
	cmp r0, #0
	beq .L082F0D88
	ldrb r0, [r4, #7]
	strb r0, [r4, #8]
	adds r0, r4, #0
	adds r0, #216
	ldr r0, [r0, #0]
	subs r0, #21
	adds r2, r4, #0
	adds r2, #48
	cmp r0, #1
	bls .L082F0D64
	ldr r0, [pc, #12]
	ldr r1, [r0, #52]
	ldr r0, [r4, #52]
	cmp r1, r0
	bge .L082F0D60
	movs r0, #1
	b .L082F0D62
	movs r5, #12
	lsls r0, r0, #12
.L082F0D60:
	movs r0, #0
.L082F0D62:
	strb r0, [r2, #0]
.L082F0D64:
	ldrb r0, [r2, #0]
	cmp r0, #0
	bne .L082F0D76
	adds r0, r4, #0
	adds r0, #100
	movs r1, #1
	bl sub_08000680
	b .L082F0D80
.L082F0D76:
	adds r0, r4, #0
	adds r0, #100
	movs r1, #0
	bl sub_08000680
.L082F0D80:
	adds r0, r4, #0
	adds r0, #100
	bl sub_080006AC
.L082F0D88:
	movs r0, #51
	bl sub_0831683C
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F0D9A
	movs r0, #51
	bl sub_083189D0
.L082F0D9A:
	movs r2, #0
	adds r5, r4, #0
	adds r5, #100
	movs r3, #128
	ldr r1, [pc, #136]
.L082F0DA4:
	ldrh r0, [r1, #36]
	adds r0, #2
	strh r0, [r1, #36]
	lsls r0, r0, #16
	asrs r0, r0, #16
	cmp r0, #128
	ble .L082F0DB4
	strh r3, [r1, #36]
.L082F0DB4:
	adds r1, #248
	adds r2, #1
	cmp r2, #7
	bls .L082F0DA4
	adds r0, r5, #0
	bl sub_080006C4
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082F0DEA
	adds r0, r4, #0
	adds r0, #216
	ldr r0, [r0, #0]
	subs r0, #21
	cmp r0, #1
	bhi .L082F0DDA
	adds r0, r5, #0
	bl sub_080006AC
.L082F0DDA:
	movs r1, #36
	ldrsh r0, [r4, r1]
	cmp r0, #0
	ble .L082F0DEA
	adds r0, r4, #0
	movs r1, #15
	bl sub_082F0880
.L082F0DEA:
	ldr r0, [r4, #52]
	ldr r1, [r4, #56]
	movs r2, #1
	bl sub_08000A1C
	lsls r0, r0, #24
	cmp r0, #0
	beq .L082F0E0C
	adds r0, r4, #0
	adds r0, #52
	adds r1, r4, #0
	adds r1, #56
	movs r2, #1
	bl sub_08000A70
	movs r0, #0
	str r0, [r4, #68]
.L082F0E0C:
	adds r0, r4, #0
	bl sub_082F066C
	adds r0, r4, #0
	bl sub_082F086C
	cmp r0, #1
	bne .L082F0E24
	adds r0, r4, #0
	movs r1, #5
	bl sub_082F0880
.L082F0E24:
	pop {r4, r5}
	pop {r0}
	bx r0
	.2byte 0x0000
	.4byte 0x02004400
