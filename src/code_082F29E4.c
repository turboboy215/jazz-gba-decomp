#include "global.h"
#include "system.h"
#include "sprite.h"
#include "text.h"
#include "link.h"
#include "obj.h"
#include "resbank.h"
#include "gax.h"
#include "main.h"
#include "map.h"
#include "regionb.h"
#include "pickup.h"
#include "actor.h"
#include "trigger.h"
#include "scene.h"
u8 *sub_082F29E4(struct Actor *a)
{
    return (u8 *)sub_082FB23C(a->unk60) + 64;
}
