#include "global.h"
#include "actor.h"
#include "gax.h"
#include "main.h"
#include "scene.h"
#include "sprite.h"
#include "link.h"
#include "regionb.h"
void sub_082FFB38(void)
{
    u32 zero;
    GAX_fx(49);
    sub_08316F10(1, 0xC0, 60);
    while (sub_08316F50())
        sub_0831A54C();
    if (gUnk_02007566 == 0)
        sub_08311C50(7, 0);
    else
        sub_08311C50(6, 0);
    gUnk_03000D14[0] = zero = 0;
    gUnk_03000D1C[0] = zero;
    gPlayer_0300250C.unk40 = zero;
    gPlayer_0300250C.unk44 = zero;
    sub_08316F10(0, 0xC0, 60);
}
