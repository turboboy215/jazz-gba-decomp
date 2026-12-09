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
void sub_082FC730(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 1, 27, 4, 0, 60, 0);
    sub_08316178(6, 2, gStr_083D6A10, 60, 0);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FC790);
}

void sub_082FC790(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 1, 27, 4, 0, 60, 0);
    sub_08316178(6, 2, gStr_083D6A24, 60, 0);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FC7F0);
}

void sub_082FC7F0(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 1, 27, 4, 0, 180, 0);
    sub_08316178(6, 2, gStr_083D6A3C, 180, 0);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FC850);
}

void sub_082FC850(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 1, 27, 4, 4, 60, 0);
    sub_08316178(6, 2, gStr_083D6A70, 60, 0);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FC8B4);
}

void sub_082FC8B4(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 1, 27, 5, 4, 240, 0);
    sub_08316178(6, 2, gStr_083D6A80, 240, 0);
    sub_083164C8(8);
    sub_083164A4(3, 1);
    sub_08316500(sub_082FC918);
}

void sub_082FC918(void)
{
    u8 *extra;
    sub_08316F10(1, 192, 30);
    while (sub_08316F50())
        sub_0831A54C();
    sub_083100D4(1);
    if (gUnk_0200755C < 4) {
        extra = sub_083152BC();
        if (extra[3] == 0) {
            extra[3] = 1;
            sub_083190E0();
            sub_08319148(-1);
            sub_08315278();
            sub_083190F0();
        }
    }
    sub_0830693C();
    sub_08302170();
}
