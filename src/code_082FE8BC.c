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
#include "pickup.h"
#include "trigger.h"
void sub_082FE8BC(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(-240, 0, 60, 0);
}

void sub_082FE8D8(void)
{
    sub_0831650C();
    sub_0831654C();
    gPlayer_0300250C.unk40 = 0;
    gPlayer_0300250C.unk44 = 0;
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 1, 27, 4, 14, 90, 1);
    sub_08316178(6, 2, gStr_083D7330, 90, 1);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FE944);
}

void sub_082FE944(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 1, 27, 5, 14, 200, 0);
    sub_08316178(6, 2, gStr_083D7358, 200, 0);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FE9A8);
}

void sub_082FE9A8(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(348, -15, 60, 0);
    sub_083160FC(18, 39, -1, 1, 1);
    sub_083160FC(19, 31, -1, 1, 1);
    sub_083160FC(20, 7, -1, 1, 1);
    sub_083160FC(21, 7, -1, 1, 1);
    sub_083160FC(22, 7, -1, 1, 1);
    sub_08316500(sub_082FEA24);
}

void sub_082FEA24(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(18, 39, -1, 1, 1);
    sub_083160FC(19, 31, -1, 1, 1);
    sub_083160FC(20, 7, -1, 1, 1);
    sub_083160FC(21, 7, -1, 1, 1);
    sub_083160FC(22, 7, -1, 1, 1);
    sub_0831628C(1, 0, 27, 4, 17, 60, 0);
    sub_08316178(6, 1, gStr_083D7398, 60, 0);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FEAD4);
}

void sub_082FEAD4(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(18, 39, -1, 1, 1);
    sub_083160FC(19, 31, -1, 1, 1);
    sub_083160FC(20, 7, -1, 1, 1);
    sub_083160FC(21, 7, -1, 1, 1);
    sub_083160FC(22, 7, -1, 1, 1);
    sub_0831628C(1, 0, 27, 4, 17, 160, 0);
    sub_08316178(6, 1, gStr_083D73A8, 160, 0);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FEB84);
}

void sub_082FEB84(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(18, 39, -1, 1, 1);
    sub_083160FC(19, 31, -1, 1, 1);
    sub_083160FC(20, 7, -1, 1, 1);
    sub_083160FC(21, 7, -1, 1, 1);
    sub_083160FC(22, 7, -1, 1, 1);
    sub_0831628C(1, 0, 27, 4, 17, 60, 0);
    sub_08316178(6, 1, gStr_083D73E4, 60, 0);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FEC34);
}

void sub_082FEC34(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(20, 7, -1, 1, 1);
    sub_083160FC(21, 7, -1, 1, 1);
    sub_083160FC(22, 7, -1, 1, 1);
    sub_083160FC(18, 27, -1, 1, 1);
    sub_083160FC(19, 31, 0, 3, 120);
    sub_083160FC(19, 37, 0, 2, 30);
    sub_08316500(sub_082FECBC);
}

void sub_082FECBC(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(20, 7, -1, 1, 1);
    sub_083160FC(21, 7, -1, 1, 1);
    sub_083160FC(22, 7, -1, 1, 1);
    sub_083160FC(18, 27, -1, 1, 1);
    sub_083160FC(19, 8, -1, 1, 1);
    sub_0831628C(1, 0, 27, 4, 16, 60, 0);
    sub_08316178(6, 1, gStr_083D73F8, 60, 0);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FED6C);
}

void sub_082FED6C(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(18, 22, -1, 1, 1);
    sub_083160FC(19, 8, -1, 1, 1);
    sub_083160FC(20, 7, -1, 1, 1);
    sub_083160FC(21, 7, -1, 1, 1);
    sub_083160FC(22, 7, -1, 1, 1);
    sub_0831628C(1, 0, 27, 4, 17, 120, 0);
    sub_08316178(6, 1, gStr_083D740C, 120, 0);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FEE1C);
}

void sub_082FEE1C(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(18, 22, 0, 3, 60);
    sub_083160FC(19, 22, 0, 3, 60);
    sub_083160FC(20, 21, 0, 3, 60);
    sub_083160FC(21, 21, 0, 3, 60);
    sub_083160FC(22, 21, 0, 3, 60);
    sub_08316500(sub_082FEE90);
}

void sub_082FEE90(void)
{
    u32 id;
    struct Actor *found;
    sub_0831650C();
    sub_0831654C();
    sub_08316308(-308, 15, 140, 0);
    sub_083160FC(18, 41, -1, 1, 1);
    sub_083160FC(19, 41, -1, 1, 1);
    sub_083160FC(20, 41, -1, 1, 1);
    sub_083160FC(21, 41, -1, 1, 1);
    sub_083160FC(22, 41, -1, 1, 1);
    id = 18;
    do {
        if (sub_082EA468(id, &found)) {
            found->unk30 = 1;
            found->unk24 = 128;
            found->unk20 = 720;
        }
        id++;
    } while (id < 23);
}
