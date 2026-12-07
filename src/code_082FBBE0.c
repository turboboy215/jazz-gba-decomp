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
void sub_082FBBE0(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_0831653C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 1, 27, 4, 0, 180, 0);
    sub_08316178(6, 2, gStr_083D6768, 180, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FBC44);
}

void sub_082FBC44(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_0831653C();
    sub_08316308(0, 0, 0, 0);
    sub_08316098(2, 0, 0, 25);
    sub_08316500(sub_082FBC78);
}

void sub_082FBC78(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_0831653C();
    sub_08316308(0, 0, 60, 0);
    sub_08316500(sub_082FBCA0);
}

void sub_082FBCA0(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_0831653C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 1, 27, 4, 13, 120, 0);
    sub_08316178(6, 2, gStr_083D67A4, 120, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FBD08);
}

void sub_082FBD08(void)
{

}

void sub_082FBD0C(void)
{

}

void sub_082FBD10(void)
{

}

void sub_082FBD14(void)
{

}

void sub_082FBD18(void)
{

}

void sub_082FBD1C(void)
{

}

void sub_082FBD20(void)
{

}

void sub_082FBD24(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_0831652C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 1, 27, 4, 0, 120, 0);
    sub_08316178(6, 2, gStr_083D67C0, 120, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FBD88);
}

void sub_082FBD88(void)
{
    sub_0831650C();
    sub_0831654C();
    sub_0831652C();
    sub_08316308(0, 0, 0, 0);
    sub_0831628C(1, 1, 27, 4, 0, 120, 0);
    sub_08316178(6, 2, gStr_083D67E4, 120, 0);
    sub_083164A4(3, 1);
    sub_083164C8(8);
    sub_08316500(sub_082FBE0C);
}

void sub_082FBDEC(void)
{

}

void sub_082FBDF0(void)
{

}

void sub_082FBDF4(void)
{

}

void sub_082FBDF8(void)
{

}

void sub_082FBDFC(void)
{

}

void sub_082FBE00(void)
{

}

void sub_082FBE04(void)
{

}

void sub_082FBE08(void)
{

}

void sub_082FBE0C(void)
{
    u8 *extra;
    s32 zero;
    sub_08316F10(1, 0xC0, 60);
    while (sub_08316F50())
        sub_0831A54C();
    sub_083100D4(1);
    sub_08305E54();
    if (gUnk_0200755C < 4) {
        extra = sub_083152BC();
        if (extra[3] == 0)
            extra[3] = 1;
    }
    sub_08311C50(19, 0);
    gUnk_03000D14[0] = zero = 0;
    gUnk_03000D1C[0] = zero;
    gPlayer_0300250C.unk40 = zero;
    gPlayer_0300250C.unk44 = zero;
    sub_08316F10(0, 0xC0, 60);
}
