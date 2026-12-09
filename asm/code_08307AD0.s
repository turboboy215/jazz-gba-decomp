	.include "asm/macros.inc"
	.syntax unified
	.text

	.thumb
	.align 1, 0
	.global sub_08307AD0
	.thumb_func
sub_08307AD0:
	adds r0, #204
	ldr r1, [r0, #0]
	negs r0, r1
	orrs r0, r1
	lsrs r0, r0, #31
	bx lr
	.4byte 0x23011C02
	.4byte 0x680030D8
	.4byte 0x2807380D
	.4byte 0x0080D82D
	.4byte 0x18404901
	.4byte 0x46876800
	.4byte 0x083DAFC0
	.4byte 0xE0034800
	.4byte 0xFFFFFF00
	.4byte 0x00402080
	.4byte 0x20006450
	.4byte 0xE01D6410
	.4byte 0xE00F2000
	.4byte 0xE0042000
	.4byte 0xE0134800
	.4byte 0xFFFFFF00
	.4byte 0x64504802
	.4byte 0x00402080
	.4byte 0xE00F6410
	.4byte 0xFFFFFF00
	.4byte 0x00402080
	.4byte 0x48016450
	.4byte 0xE0076410
	.4byte 0xFFFFFF00
	.4byte 0x00402080
	.4byte 0x64106450
	.4byte 0x2300E000
	.4byte 0xD0032B00
	.4byte 0x31C81C11
	.4byte 0x60084801
	.4byte 0x00004770
	.4byte 0x08307EE1
