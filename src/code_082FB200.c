#include "global.h"
#include "actor.h"
#include "sprite.h"
#include "map.h"
#include "main.h"
#include "gax.h"
#include "regionb.h"
void sub_082FB200(struct Shot *s)
{
    if (s->unkE == 0)
        sub_08000680(&s->sprite, 3);
    else
        sub_08000680(&s->sprite, 2);
    if (!sub_080006C4(&s->sprite))
        sub_082F4B78(s);
}
