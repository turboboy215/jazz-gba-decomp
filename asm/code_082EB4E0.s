	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_082EB4E0
	.thumb_func
sub_082EB4E0:
	.2byte 0xb510 @ push {r4, lr}
	.2byte 0x1c04 @ adds r4, r0, #0
	.2byte 0x1c0a @ adds r2, r1, #0
	.2byte 0x2000 @ movs r0, #0
	.2byte 0x71e2 @ strb r2, [r4, #7]
	.2byte 0x1c21 @ adds r1, r4, #0
	.2byte 0x3150 @ adds r1, #80
	.2byte 0x8008 @ strh r0, [r1, #0]
	.2byte 0x3102 @ adds r1, #2
	.2byte 0x4804 @ ldr r0, [pc, #16]
	.2byte 0x8008 @ strh r0, [r1, #0]
	.2byte 0x2a08 @ cmp r2, #8
	.2byte 0xd872 @ bhi.n 0x82eb5e0
	.2byte 0x0090 @ lsls r0, r2, #2
	.2byte 0x4902 @ ldr r1, [pc, #8]
	.2byte 0x1840 @ adds r0, r0, r1
	.2byte 0x6800 @ ldr r0, [r0, #0]
	.2byte 0x4687 @ mov pc, r0
	.2byte 0xffee @ .raw
	.2byte 0x0000 @ movs r0, r0
	.2byte 0x63d4 @ str r4, [r2, #60]
	.2byte 0x083d @ lsrs r5, r7, #32
	.2byte 0x1c21 @ adds r1, r4, #0
	.2byte 0x31c8 @ adds r1, #200
	.2byte 0x4804 @ ldr r0, [pc, #16]
	.2byte 0x6008 @ str r0, [r1, #0]
	.2byte 0xf7ff, 0xff2c @ bl 0x82eb370
	.2byte 0x211f @ movs r1, #31
	.2byte 0x4008 @ ands r0, r1
	.2byte 0x301e @ adds r0, #30
	.2byte 0x83a0 @ strh r0, [r4, #28]
	.2byte 0xe05e @ b.n 0x82eb5e0
	.2byte 0x0000 @ movs r0, r0
	.2byte 0xb865 @ @ <UNDEFINED> instruction: 0xb865
	.2byte 0x082e @ lsrs r6, r5, #32
	.2byte 0x1c21 @ adds r1, r4, #0
	.2byte 0x31c8 @ adds r1, #200
	.2byte 0x4803 @ ldr r0, [pc, #12]
	.2byte 0x6008 @ str r0, [r1, #0]
	.2byte 0xf7ff, 0xff1e @ bl 0x82eb370
	.2byte 0x2101 @ movs r1, #1
	.2byte 0x4008 @ ands r0, r1
	.2byte 0x3002 @ adds r0, #2
	.2byte 0xe050 @ b.n 0x82eb5de
	.2byte 0xb745 @ @ <UNDEFINED> instruction: 0xb745
	.2byte 0x082e @ lsrs r6, r5, #32
	.2byte 0x1c21 @ adds r1, r4, #0
	.2byte 0x31c8 @ adds r1, #200
	.2byte 0x4803 @ ldr r0, [pc, #12]
	.2byte 0x6008 @ str r0, [r1, #0]
	.2byte 0xf7ff, 0xff12 @ bl 0x82eb370
	.2byte 0x2101 @ movs r1, #1
	.2byte 0x4008 @ ands r0, r1
	.2byte 0x8420 @ strh r0, [r4, #32]
	.2byte 0xe045 @ b.n 0x82eb5e0
	.2byte 0xba21 @ .raw rev r1, r4
	.2byte 0x082e @ lsrs r6, r5, #32
	.2byte 0x1c20 @ adds r0, r4, #0
	.2byte 0x30c8 @ adds r0, #200
	.2byte 0x4902 @ ldr r1, [pc, #8]
	.2byte 0x6001 @ str r1, [r0, #0]
	.2byte 0x2000 @ movs r0, #0
	.2byte 0x8160 @ strh r0, [r4, #10]
	.2byte 0xe03c @ b.n 0x82eb5e0
	.2byte 0x0000 @ movs r0, r0
	.2byte 0xbc69 @ pop {r0, r3, r5, r6}
	.2byte 0x082e @ lsrs r6, r5, #32
	.2byte 0x1c21 @ adds r1, r4, #0
	.2byte 0x31c8 @ adds r1, #200
	.2byte 0x4801 @ ldr r0, [pc, #4]
	.2byte 0x6008 @ str r0, [r1, #0]
	.2byte 0xe034 @ b.n 0x82eb5e0
	.2byte 0x0000 @ movs r0, r0
	.2byte 0xbead @ .raw bkpt 0x00ad
	.2byte 0x082e @ lsrs r6, r5, #32
	.2byte 0x1c21 @ adds r1, r4, #0
	.2byte 0x31c8 @ adds r1, #200
	.2byte 0x4801 @ ldr r0, [pc, #4]
	.2byte 0x6008 @ str r0, [r1, #0]
	.2byte 0xe02c @ b.n 0x82eb5e0
	.2byte 0x0000 @ movs r0, r0
	.2byte 0xbf19 @ ittee ne
	.2byte 0x082e @ lsrne r6, r5, #32
	.2byte 0x1c21 @ addne r1, r4, #0
	.2byte 0x31c8 @ addeq r1, #200
	.2byte 0x4801 @ ldreq r0, [pc, #4]
	.2byte 0x6008 @ str r0, [r1, #0]
	.2byte 0xe024 @ b.n 0x82eb5e0
	.2byte 0x0000 @ movs r0, r0
	.2byte 0xbbd5 @ .raw cbnz r5, 0x82eb610
	.2byte 0x082e @ lsrs r6, r5, #32
	.2byte 0x1c21 @ adds r1, r4, #0
	.2byte 0x31c8 @ adds r1, #200
	.2byte 0x4804 @ ldr r0, [pc, #16]
	.2byte 0x6008 @ str r0, [r1, #0]
	.2byte 0xf7ff, 0xfee4 @ bl 0x82eb370
	.2byte 0x2101 @ movs r1, #1
	.2byte 0x4008 @ ands r0, r1
	.2byte 0x3001 @ adds r0, #1
	.2byte 0x8420 @ strh r0, [r4, #32]
	.2byte 0xe016 @ b.n 0x82eb5e0
	.2byte 0x0000 @ movs r0, r0
	.2byte 0xbad9 @ .raw revsh r1, r3
	.2byte 0x082e @ lsrs r6, r5, #32
	.2byte 0x1c21 @ adds r1, r4, #0
	.2byte 0x31c8 @ adds r1, #200
	.2byte 0x480a @ ldr r0, [pc, #40]
	.2byte 0x6008 @ str r0, [r1, #0]
	.2byte 0x3998 @ subs r1, #152
	.2byte 0x2001 @ movs r0, #1
	.2byte 0x780a @ ldrb r2, [r1, #0]
	.2byte 0x1a80 @ subs r0, r0, r2
	.2byte 0x7008 @ strb r0, [r1, #0]
	.2byte 0xf7ff, 0xfed1 @ bl 0x82eb370
	.2byte 0x2103 @ movs r1, #3
	.2byte 0x4008 @ ands r0, r1
	.2byte 0x3001 @ adds r0, #1
	.2byte 0x8460 @ strh r0, [r4, #34]
	.2byte 0x7a21 @ ldrb r1, [r4, #8]
	.2byte 0x2904 @ cmp r1, #4
	.2byte 0xd101 @ bne.n 0x82eb5e0
	.2byte 0x3001 @ adds r0, #1
	.2byte 0x8460 @ strh r0, [r4, #34]
	.2byte 0xbc10 @ pop {r4}
	.2byte 0xbc01 @ pop {r0}
	.2byte 0x4700 @ bx r0
	.2byte 0x0000
	.4byte 0x082EB949
