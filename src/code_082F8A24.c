#include "global.h"
#include "system.h"
#include "sprite.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "regionb.h"
#include "pickup.h"
#include "actor.h"

void sub_082F8A24(struct Actor *a, int type)
{
    switch (type) {
    case 0:
        sub_082FB978(0, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 10, 0xFFFF, 0xFFFF, (void *)0x082F4C69);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 1:
        sub_082FB978(1, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 11, 0xFFFF, 0xFFFF, (void *)0x082F4E91);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 2:
        sub_082FB978(2, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 12, 0xFFFF, 0xFFFF, (void *)0x082F4F89);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 3:
        sub_082FB978(3, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 13, 0xFFFF, 0xFFFF, (void *)0x082F5065);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 4:
        sub_082FB978(4, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 14, 0xFFFF, 0xFFFF, (void *)0x082F5295);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 5:
        sub_082FB978(5, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 15, 0xFFFF, 0xFFFF, (void *)0x082F5539);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 6:
        sub_082FB978(6, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 16, 0xFFFF, 0xFFFF, (void *)0x082F56C5);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 7:
        sub_082FB978(7, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 17, 0xFFFF, 0xFFFF, (void *)0x082F57A5);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 8:
        sub_082FB978(8, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 18, 0xFFFF, 0xFFFF, (void *)0x082F5A1D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 9:
        sub_082FB978(9, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 19, 0xFFFF, 0xFFFF, (void *)0x082F5F8D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 10:
        sub_082FB978(10, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 20, 0xFFFF, 0xFFFF, (void *)0x082F5C35);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 11:
        sub_082FB978(11, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 21, 0xFFFF, 0xFFFF, (void *)0x082F62D1);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 12:
        sub_082FB978(12, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 22, 0xFFFF, 0xFFFF, (void *)0x082F64C9);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 13:
        sub_082FB978(13, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 23, 0xFFFF, 0xFFFF, (void *)0x082F65C9);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 14:
        sub_082FB978(14, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 24, 0xFFFF, 0xFFFF, (void *)0x082F67D1);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 15:
        sub_082FB978(15, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 25, 0xFFFF, 0xFFFF, (void *)0x082F6B25);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 16:
        sub_082FB978(16, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 26, 0xFFFF, 0xFFFF, (void *)0x082F6D21);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 17:
        sub_082FB978(17, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 27, 0xFFFF, 0xFFFF, (void *)0x082F7015);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 18:
        sub_082FB978(18, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 28, 0xFFFF, 0xFFFF, (void *)0x082F70F1);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 19:
        sub_082FB978(19, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 29, 0xFFFF, 0xFFFF, (void *)0x082F73B5);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 20:
        sub_082FB978(20, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 30, 0xFFFF, 0xFFFF, (void *)0x082F759D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 21:
        sub_082FB978(21, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 31, 0xFFFF, 0xFFFF, (void *)0x082F7755);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 22:
        sub_082FB978(22, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 32, 0xFFFF, 0xFFFF, (void *)0x082F7A2D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 27:
        sub_082FB978(27, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 37, 0xFFFF, 0xFFFF, (void *)0x082F7E21);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 23:
        sub_082FB978(23, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 33, 0xFFFF, 0xFFFF, (void *)0x082F8175);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 24:
        sub_082FB978(24, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 34, 0xFFFF, 0xFFFF, (void *)0x082F8591);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 25:
        sub_082FB978(25, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 35, 0xFFFF, 0xFFFF, (void *)0x082F838D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    case 26:
        sub_082FB978(26, a->unk60, (s32)a);
        sub_082FB9A8(a->unk60, 36, 0xFFFF, 0xFFFF, (void *)0x082F890D);
        sub_082FB9BC(a->unk60, 0, 1, 0, 0);
        break;
    }
}
