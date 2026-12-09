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
void sub_082FC228(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_08316098(2, 0, 0, 60);
    sub_083160FC(1, 7, -1, 0, 300);
    sub_08316500(sub_082FC270);
}

void sub_082FC270(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(60, 0, 30, 0);
    sub_083160FC(1, 7, -1, 0, 1);
    sub_08316500(sub_082FC2A8);
}

void sub_082FC2A8(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(1, 7, -1, 0, 1);
    sub_0831628C(1, 1, 27, 4, 1, 60, 0);
    sub_08316178(6, 2, gStr_083D68B8, 60, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FC31C);
}

void sub_082FC31C(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(1, 7, -1, 0, 1);
    sub_0831628C(1, 1, 27, 4, 12, 180, 0);
    sub_08316178(6, 2, gStr_083D68C8, 180, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FC390);
}

void sub_082FC390(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(1, 7, -1, 0, 1);
    sub_0831628C(1, 1, 27, 4, 12, 120, 0);
    sub_08316178(6, 2, gStr_083D6900, 120, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FC404);
}

void sub_082FC404(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(1, 7, -1, 0, 1);
    sub_0831628C(1, 1, 27, 4, 12, 180, 0);
    sub_08316178(6, 2, gStr_083D6928, 180, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FC478);
}

void sub_082FC478(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(1, 7, -1, 0, 1);
    sub_0831628C(1, 1, 27, 4, 12, 120, 0);
    sub_08316178(6, 2, gStr_083D6960, 120, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FC4EC);
}

void sub_082FC4EC(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(1, 7, -1, 0, 1);
    sub_0831628C(1, 1, 27, 4, 12, 120, 0);
    sub_08316178(6, 2, gStr_083D6988, 120, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FC560);
}

void sub_082FC560(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(1, 7, -1, 0, 1);
    sub_0831628C(1, 1, 27, 4, 12, 120, 0);
    sub_08316178(6, 2, gStr_083D69C0, 120, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FC5D4);
}

void sub_082FC5D4(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_083160FC(1, 7, -1, 0, 1);
    sub_0831628C(1, 1, 27, 4, 12, 60, 0);
    sub_08316178(6, 2, gStr_083D69E8, 60, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FC648);
}

void sub_082FC648(void)
{

}

void sub_082FC64C(void)
{

}

void sub_082FC650(void)
{
    int x, n;
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    x = gPlayer_0300250C.x >> 8;
    if (x > 370)
        n = 1;
    else if (x > 179)
        goto next;
    else
        n = 2;
    sub_08316098(n, 0, 0, 35);
    sub_08316500(sub_082FC650);
    return;
next:
    sub_08316500(sub_082FC6A8);
}
