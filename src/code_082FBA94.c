#include "global.h"
#include "actor.h"
#include "gax.h"
#include "main.h"
#include "scene.h"
#include "sprite.h"
#include "link.h"
#include "regionb.h"
#include "map.h"
#include "system.h"
#include "text.h"
#include "obj.h"
#include "resbank.h"
#include "pickup.h"
#include "trigger.h"
void sub_082FBA94(void)
{
    GAX_fx(49);
    sub_08316F10(1, 0xC0, 60);
    while (sub_08316F50())
        sub_0831A54C();
    sub_08311C50(16, 0);
    gUnk_03000D14[0] = 0;
    gUnk_03000D1C[0] = 0;
    gPlayer_0300250C.unk40 = 0;
    gPlayer_0300250C.unk44 = 0;
    sub_08316F10(0, 0xC0, 60);
}

void sub_082FBAE8()
{
    if (!sub_08001E18(6)) {
        sub_0831650C();
        sub_0831653C();
        sub_08316308(0, 0xffffff64, 60, 0);
        sub_08316500(sub_082FBB1C);
    }
}
