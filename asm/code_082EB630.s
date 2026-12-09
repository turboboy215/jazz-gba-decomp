	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EB630
	.thumb_func
sub_082EB630:
	push {r4, r5, lr}
	adds r5, r0, #0
	movs r1, #6
	bl sub_082F8A24
	movs r4, #0
	movs r1, #1
	strb r1, [r5, #5]
	movs r0, #2
	strb r0, [r5, #6]
	adds r0, r5, #0
	adds r0, #46
	strb r1, [r0, #0]
	adds r0, #1
	strb r1, [r0, #0]
	adds r0, r5, #0
	bl sub_08306E28
	adds r0, r5, #0
	adds r0, #80
	strh r4, [r0, #0]
	adds r0, #2
	strh r4, [r0, #0]
	adds r1, r5, #0
	adds r1, #60
	movs r0, #50
	strb r0, [r1, #0]
	str r4, [r5, #68]
	movs r0, #100
	str r0, [r5, #64]
	movs r1, #250
	lsls r1, r1, #1
	str r1, [r5, #72]
	movs r0, #128
	lsls r0, r0, #4
	str r0, [r5, #76]
	ldr r0, [pc, #16]
	ldrb r0, [r0, #0]
	cmp r0, #1
	beq .L082EB6A4
	cmp r0, #1
	bgt .L082EB690
	cmp r0, #0
	beq .L082EB69A
	b .L082EB6C2
	movs r0, r0
	strb r6, [r4, #21]
	lsls r0, r0, #8
.L082EB690:
	cmp r0, #2
	beq .L082EB6B0
	cmp r0, #3
	beq .L082EB6BC
	b .L082EB6C2
.L082EB69A:
	adds r1, r5, #0
	adds r1, #90
	movs r0, #150
	strh r0, [r1, #0]
	b .L082EB6C2
.L082EB6A4:
	adds r1, r5, #0
	adds r1, #90
	movs r0, #150
	lsls r0, r0, #1
	strh r0, [r1, #0]
	b .L082EB6C2
.L082EB6B0:
	adds r1, r5, #0
	adds r1, #90
	movs r0, #200
	lsls r0, r0, #1
	strh r0, [r1, #0]
	b .L082EB6C2
.L082EB6BC:
	adds r0, r5, #0
	adds r0, #90
	strh r1, [r0, #0]
.L082EB6C2:
	adds r0, r5, #0
	adds r0, #87
	movs r1, #0
	strb r1, [r0, #0]
	adds r0, #1
	movs r2, #1
	strb r2, [r0, #0]
	subs r0, #2
	strb r1, [r0, #0]
	adds r1, r5, #0
	adds r1, #84
	ldr r0, [pc, #32]
	strh r0, [r1, #0]
	ldr r0, [pc, #32]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	bge .L082EB708
	adds r0, r5, #0
	adds r0, #48
	strb r2, [r0, #0]
	adds r0, #52
	ldr r1, [pc, #20]
	movs r2, #11
	movs r3, #0
	bl sub_080002E0
	b .L082EB71E
	movs r0, r0
	lsrs r0, r7, #14
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
	subs r1, #208
	lsrs r3, r2, #32
.L082EB708:
	adds r1, r5, #0
	adds r1, #48
	movs r0, #0
	strb r0, [r1, #0]
	adds r0, r5, #0
	adds r0, #100
	ldr r1, [pc, #36]
	movs r2, #12
	movs r3, #0
	bl sub_080002E0
.L082EB71E:
	movs r0, #0
	strb r0, [r5, #8]
	adds r0, r5, #0
	movs r1, #1
	bl sub_082EB4E0
	adds r1, r5, #0
	adds r1, #220
	ldr r0, [pc, #16]
	str r0, [r1, #0]
	bl sub_082EB340
	pop {r4, r5}
	pop {r0}
	bx r0
	.4byte 0x081339D0

	.thumb
	.align 1, 0
	.global sub_082EB740
	.thumb_func
sub_082EB740:
	push {r0, r2, r3, r5, r6, r7, lr}
	lsrs r6, r5, #32
	push {r4, r5, lr}
	adds r5, r0, #0
	ldrb r0, [r5, #8]
	cmp r0, #1
	beq .L082EB75A
	ldrb r0, [r5, #7]
	strb r0, [r5, #8]
	adds r0, r5, #0
	adds r0, #100
	bl sub_080006AC
.L082EB75A:
	ldr r0, [pc, #20]
	ldr r1, [r0, #52]
	ldr r0, [r5, #52]
	cmp r1, r0
	bge .L082EB774
	adds r0, r5, #0
	adds r0, #48
	movs r1, #1
	strb r1, [r0, #0]
	subs r1, #129
	b .L082EB77E
	movs r5, #12
	lsls r0, r0, #12
.L082EB774:
	adds r0, r5, #0
	adds r0, #48
	movs r1, #0
	strb r1, [r0, #0]
	movs r1, #128
.L082EB77E:
	str r1, [r5, #64]
	adds r3, r0, #0
	ldr r0, [pc, #64]
	ldr r0, [r0, #52]
	asrs r0, r0, #8
	ldr r2, [r5, #52]
	asrs r1, r2, #8
	subs r0, r0, r1
	cmp r0, #0
	bge .L082EB794
	negs r0, r0
.L082EB794:
	cmp r0, #80
	ble .L082EB810
	movs r0, #128
	lsls r0, r0, #1
	subs r0, r0, r1
	cmp r0, #0
	bge .L082EB7A4
	negs r0, r0
.L082EB7A4:
	cmp r0, #16
	ble .L082EB810
	ldr r0, [r5, #64]
	adds r0, r2, r0
	str r0, [r5, #52]
	ldrb r3, [r3, #0]
	cmp r3, #1
	bne .L082EB7C8
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #13
	bl sub_08000680
	b .L082EB7D4
	movs r0, r0
	movs r5, #12
	lsls r0, r0, #12
.L082EB7C8:
	adds r4, r5, #0
	adds r4, #100
	adds r0, r4, #0
	movs r1, #14
	bl sub_08000680
.L082EB7D4:
	adds r0, r4, #0
	bl sub_08000704
	lsls r0, r0, #24
	cmp r0, #0
	bne .L082EB818
	ldrh r1, [r5, #34]
	movs r2, #34
	ldrsh r0, [r5, r2]
	cmp r0, #0
	ble .L082EB7F0
	subs r0, r1, #1
	strh r0, [r5, #34]
	b .L082EB818
.L082EB7F0:
	bl sub_082EB370
	movs r1, #15
	ands r0, r1
	cmp r0, #10
	bhi .L082EB806
	adds r0, r5, #0
	movs r1, #3
	bl sub_082EB4E0
	b .L082EB818
.L082EB806:
	adds r0, r5, #0
	movs r1, #2
	bl sub_082EB4E0
	b .L082EB818
.L082EB810:
	adds r0, r5, #0
	movs r1, #0
	bl sub_082EB4E0
.L082EB818:
	ldr r0, [pc, #68]
	ldr r1, [r0, #52]
	asrs r1, r1, #8
	ldr r0, [r5, #52]
	asrs r0, r0, #8
	subs r1, r1, r0
	cmp r1, #0
	bge .L082EB82A
	negs r1, r1
.L082EB82A:
	cmp r1, #220
	ble .L082EB836
	adds r0, r5, #0
	movs r1, #3
	bl sub_082EB4E0
.L082EB836:
	adds r0, r5, #0
	bl sub_082EB3A8
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EB85A
	adds r0, r5, #0
	bl sub_082EB478
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EB85A
	adds r0, r5, #0
	movs r1, #7
	bl sub_082EB4E0
.L082EB85A:
	pop {r4, r5}
	pop {r0}
	bx r0
	.4byte 0x0300250C

	.thumb
	.align 1, 0
	.global sub_082EB864
	.thumb_func
sub_082EB864:
	push {r4, r5, r6, lr}
	adds r4, r0, #0
	ldrb r0, [r4, #8]
	cmp r0, #0
	beq .L082EB87A
	ldrb r0, [r4, #7]
	strb r0, [r4, #8]
	adds r0, r4, #0
	adds r0, #100
	bl sub_080006AC
.L082EB87A:
	adds r0, r4, #0
	adds r0, #216
	ldr r0, [r0, #0]
	subs r0, #7
	adds r5, r4, #0
	adds r5, #100
	adds r6, r4, #0
	adds r6, #48
	cmp r0, #1
	bhi .L082EB8AC
	ldrb r0, [r6, #0]
	cmp r0, #1
	bne .L082EB89E
	adds r0, r5, #0
	movs r1, #11
	bl sub_08000680
	b .L082EB8A6
.L082EB89E:
	adds r0, r5, #0
	movs r1, #12
	bl sub_08000680
.L082EB8A6:
	adds r0, r5, #0
	bl sub_08000704
.L082EB8AC:
	ldrb r6, [r6, #0]
	cmp r6, #1
	bne .L082EB8B8
	adds r0, r5, #0
	movs r1, #11
	b .L082EB8BC
.L082EB8B8:
	adds r0, r5, #0
	movs r1, #12
.L082EB8BC:
	bl sub_08000680
	adds r1, r4, #0
	adds r1, #80
	movs r0, #20
	strh r0, [r1, #0]
	adds r0, r5, #0
	bl sub_080006AC
	ldrh r1, [r4, #28]
	movs r2, #28
	ldrsh r0, [r4, r2]
	cmp r0, #0
	bgt .L082EB8F8
	bl sub_082EB370
	movs r1, #15
	ands r0, r1
	cmp r0, #10
	bls .L082EB8EE
	adds r0, r4, #0
	movs r1, #3
	bl sub_082EB4E0
	b .L082EB8FC
.L082EB8EE:
	adds r0, r4, #0
	movs r1, #2
	bl sub_082EB4E0
	b .L082EB8FC
.L082EB8F8:
	subs r0, r1, #1
	strh r0, [r4, #28]
.L082EB8FC:
	ldr r0, [pc, #68]
	ldr r1, [r0, #52]
	asrs r1, r1, #8
	ldr r0, [r4, #52]
	asrs r0, r0, #8
	subs r1, r1, r0
	cmp r1, #0
	bge .L082EB90E
	negs r1, r1
.L082EB90E:
	cmp r1, #220
	ble .L082EB91A
	adds r0, r4, #0
	movs r1, #3
	bl sub_082EB4E0
.L082EB91A:
	adds r0, r4, #0
	bl sub_082EB3A8
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EB93E
	adds r0, r4, #0
	bl sub_082EB478
	lsls r0, r0, #24
	lsrs r0, r0, #24
	cmp r0, #1
	bne .L082EB93E
	adds r0, r4, #0
	movs r1, #7
	bl sub_082EB4E0
.L082EB93E:
	pop {r4, r5, r6}
	pop {r0}
	bx r0
	.4byte 0x0300250C
