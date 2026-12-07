#include "actor.h"
#include "gax.h"
#include "global.h"
#include "link.h"
#include "main.h"
#include "map.h"
#include "multi_sio.h"
#include "oam.h"
#include "obj.h"
#include "resbank.h"
#include "scene.h"
#include "sprite.h"
#include "system.h"
#include "text.h"
#include "regionb.h"
void sub_082FEF80(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(470, -200, 10, 0);
    sub_08316500(sub_082FEFA8);
}

void sub_082FEFA8(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 14, 27, 4, 15, 180, 120);
    sub_08316178(6, 15, gStr_083D742C, 180, 120);
    sub_083160FC(6, 7, -1, 1, 1);
    sub_083160FC(7, 40, -1, 1, 1);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FF02C);
}

void sub_082FF02C(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 14, 27, 4, 15, 180, 0);
    sub_08316178(6, 15, gStr_083D7460, 180, 0);
    sub_083160FC(6, 7, -1, 1, 1);
    sub_083160FC(7, 40, -1, 1, 1);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FF0B0);
}

void sub_082FF0B0(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 14, 27, 4, 17, 60, 0);
    sub_08316178(6, 15, gStr_083D749C, 60, 0);
    sub_083160FC(6, 21, -1, 1, 1);
    sub_083160FC(7, 28, -1, 1, 1);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FF134);
}

void sub_082FF134(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 14, 27, 4, 17, 180, 0);
    sub_08316178(6, 15, gStr_083D74B0, 180, 0);
    sub_083160FC(6, 21, -1, 1, 1);
    sub_083160FC(7, 8, -1, 1, 1);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FF1B8);
}

void sub_082FF1B8(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 14, 27, 4, 17, 120, 0);
    sub_08316178(6, 15, gStr_083D74E4, 120, 0);
    sub_083160FC(6, 21, -1, 1, 1);
    sub_083160FC(7, 8, -1, 1, 1);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FF23C);
}

void sub_082FF23C(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 14, 27, 4, 17, 120, 0);
    sub_08316178(6, 15, gStr_083D7504, 120, 0);
    sub_083160FC(6, 21, -1, 1, 1);
    sub_083160FC(7, 8, -1, 1, 1);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FF2C0);
}

void sub_082FF2C0(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0xFFFFFE3E, 180, 60, 0);
    sub_083160FC(6, 41, -1, 1, 1);
    sub_083160FC(7, 41, -1, 1, 1);
}

void sub_082FF308(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_0831653C();
    sub_083160FC(74, 43, -1, 0, 0);
    sub_08316308(0xFFFFFE0C, 90, 45, 0);
    sub_08316500(sub_082FF34C);
}

void sub_082FF34C(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_0831653C();
    sub_083160FC(74, 43, -1, 0, 0);
    sub_08316308(0, 0, 60, 0);
    sub_08316500(sub_082FF38C);
}

void sub_082FF38C(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_0831653C();
    sub_08316308(0, 0, 60, 0);
    sub_08316308(500, -90, 60, 0);
    sub_08316500(sub_082FF3C4);
}

void sub_082FF3C4(void)
{
    sub_0831653C();
}

void sub_082FF3D0(void)
{
    GAX_fx(49);
    sub_08316F10(1, 0xC0, 60);
    while (sub_08316F50())
        sub_0831A54C();
    sub_08311C50(12, 0);
    gUnk_03000D14[0] = 0;
    gUnk_03000D1C[0] = 0;
    gPlayer_0300250C.unk40 = 0;
    gPlayer_0300250C.unk44 = 0;
    sub_08316F10(0, 0xC0, 60);
}
