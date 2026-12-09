#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "regionb.h"
#include "system.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "pickup.h"
#include "trigger.h"

void sub_08300AEC(void)
{
    sub_0831654C();
    sub_0831650C();
    sub_082FB6D8(0, 0);
    sub_08316098(2, 0, 0, 35);
    sub_08316098(1, 0, 0, 80);
    if (gUnk_03003F0C == 4)
        sub_08316500(sub_08300B64);
    if (gUnk_03003F0C == 9)
        sub_08316500(sub_08301098);
    if (gUnk_03003F0C == 14)
        sub_08316500(sub_083013CC);
    if (gUnk_03003F0C == 19)
        sub_08316500(sub_08301940);
}
