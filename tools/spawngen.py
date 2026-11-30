#!/usr/bin/env python3
"""tools/spawngen.py ADDR... > work/spawn.c: C drafts for region-B shot spawners (session 12).

A spawner takes a `struct Spawner *` (its +0x10 is the owning actor), allocates a shot with
Shot_Alloc (082F4B44) and fills owner, hasSprite/unk4, facing (unkE), y/x offsets from the actor,
x velocity (unk1C), sprite bank/anim per facing, and plays a sound (guarded by Sfx_IsPlaying, and
optionally by the on-screen test 08302078). The register-tracking extractor below reads those
constants from tools/disasm.py output; extra constant stores (timer, unk8, unk20) are placed before
the facing test or after the sound, in ROM order. Functions whose shape differs are skipped (stderr).
Check the output with tools/batch_check.py; 11 of 29 spawners matched straight from it, the rest by hand.
"""
import re, subprocess, sys
def dis(a):
    out = subprocess.run(['python3','tools/disasm.py',a], capture_output=True, text=True).stdout
    L = []
    for l in out.splitlines():
        m = re.match(r'([0-9A-F]{8}):\s+(.*)', l)
        if m: L.append((int(m.group(1),16), m.group(2).strip()))
    return L
def s32(v): v &= 0xFFFFFFFF; return v - (1<<32) if v & 0x80000000 else v
def extract(a):
    R = {}; P = {'stores': [], 'inits': [], 'fx': [], 'guard': False, 'onscreen': False, 'extra': []}
    phase = 0
    pending_cb = None
    for addr, ins in dis(a):
        t = re.split(r'[\s,]+', ins.replace('[','').replace(']','').replace('#','').replace('=',''))
        op = t[0]
        try:
            if op == 'movs' and t[2].lstrip('-').isdigit(): R[t[1]] = int(t[2])
            elif op == 'lsls' and isinstance(R.get(t[2]), int): R[t[1]] = R[t[2]] << int(t[3])
            elif op == 'negs' and isinstance(R.get(t[2]), int): R[t[1]] = -R[t[2]]
            elif op == 'ldr' and t[2].startswith('0x'): R[t[1]] = s32(int(t[2],16))
            elif op == 'ldr' and t[2] == 'sp': R[t[1]] = 'shot'
            elif op == 'ldr' and t[2] == 'r4' and t[3] == '16': R[t[1]] = 'actor'
            elif op == 'ldr' and R.get(t[2]) == 'actor' and t[3] in ('52','56'): R[t[1]] = ('ax' if t[3]=='52' else 'ay', 0)
            elif op == 'adds' and len(t) == 4 and t[3].isdigit() and R.get(t[2]) == 'shot': R[t[1]] = ('shotf', int(t[3]))
            elif op == 'adds' and len(t) == 3 and t[2].isdigit() and R.get(t[1]) == 'shot': R[t[1]] = ('shotf', int(t[2]))
            elif op == 'adds' and len(t) == 4 and isinstance(R.get(t[2]), tuple) and isinstance(R.get(t[3]), int):
                R[t[1]] = (R[t[2]][0], R[t[2]][1] + R[t[3]])
            elif op == 'adds' and len(t) == 4 and isinstance(R.get(t[3]), tuple) and isinstance(R.get(t[2]), int):
                R[t[1]] = (R[t[3]][0], R[t[3]][1] + R[t[2]])
            elif op == 'ldrb' and R.get(t[2]) == 'shot' and t[3] == '14' and phase == 0: phase = 1
            elif op in ('str', 'strh', 'strb'):
                base = R.get(t[2]); off = int(t[3]) if len(t) > 3 else 0
                if base == 'shot':
                    P['stores'].append((off, R.get(t[1])))
                    if off not in (3, 4, 14, 16, 20, 24, 28, 140, 144): P['extra'].append((phase, op, off, R.get(t[1])))
                elif isinstance(base, tuple) and base[0] == 'shotf': P['stores'].append((base[1] + off, R.get(t[1])))
            elif op == 'bl' and t[1] in ('Sprite_Init', 'sub_080002E0'):
                P['inits'].append((R.get('r1'), R.get('r2'), R.get('r3')))
                if len(P['inits']) == 2: phase = 2
                R = {k: v for k, v in R.items() if k in ('r4','r5','r6','r7')}
            elif op == 'bl' and t[1] in ('Sfx_IsPlaying',): P['guard'] = True
            elif op == 'bl' and t[1] in ('GAX_fx',): P['fx'].append(R.get('r0'))
            elif op == 'bl' and t[1] in ('sub_08302078',): P['onscreen'] = True; R = {}
            elif op == 'bl': R = {k: v for k, v in R.items() if k in ('r4','r5','r6','r7')}
            else:
                if len(t) > 1 and t[1] in R and op not in ('cmp','str','strb','strh','b.n','bne.n','beq.n','bx','push','pop'):
                    R.pop(t[1], None)
        except (ValueError, IndexError):
            pass
    return P
HDR = '#include "global.h"\n#include "actor.h"\n#include "sprite.h"\n#include "gax.h"\n#include "regionb.h"\n'
def h(v): return ('-0x%X' % -v) if v < 0 else ('0x%X' % v)
def gen(a):
    P = extract(a); st = dict()
    xs = [v for o, v in P['stores'] if o == 20]
    d = {o: v for o, v in P['stores']}
    if len(xs) != 2 or len(P['inits']) != 2 or 24 not in d or 140 not in d or 28 not in d: return None
    dy = -d[24][1]; cb = d[140]; vx = d[28]
    F = {6: 'timer', 8: 'unk8', 32: 'unk20'}
    pre = post = ''
    for ph, op, o, v in P['extra']:
        if o not in F or not isinstance(v, int): return None
        line = '        s->%s = %s;\n' % (F[o], h(v))
        if ph == 0: pre += line
        elif ph == 2: post += line
        else: return None
    if P['fx'] and P['guard'] and P['onscreen']: fx = '        if (!(u8)sub_0831683C(%d) && sub_08302078(s->x >> 8, s->y >> 8))\n            GAX_fx(%d);\n' % (P['fx'][0], P['fx'][0])
    elif P['fx'] and P['guard']: fx = '        if (!(u8)sub_0831683C(%d))\n            GAX_fx(%d);\n' % (P['fx'][0], P['fx'][0])
    elif P['fx']: fx = '        GAX_fx(%d);\n' % P['fx'][0]
    else: fx = ''
    (b1, a1, _), (b2, a2, _) = P['inits']
    return f"""//@ {a} sub_{a}
void sub_{a}(struct Spawner *sp)
{{
    struct Shot *s;
    u8 r = sub_082F4B44(&s);
    if (r == 1) {{
        s->owner = sp;
        s->hasSprite = r;
        s->unk4 = r;
        s->unkE = sp->actor->unk30;
        s->y = sp->actor->y - {h(dy)};
        s->unk10 = sp->actor->unk3C + 1;
        s->callback = (void *)0x{cb:08X};
{pre}        if (s->unkE == 0) {{
            s->unk1C = {h(vx)};
            s->x = sp->actor->x + {h(xs[0][1])};
            sub_080002E0(&s->sprite, (struct AnimBank *)0x{b1:08X}, {a1}, 0);
        }} else {{
            s->unk1C = {h(-vx)};
            s->x = sp->actor->x - {h(-xs[1][1])};
            sub_080002E0(&s->sprite, (struct AnimBank *)0x{b2:08X}, {a2}, 0);
        }}
{fx}{post}    }}
}}
"""
def main():
    out = HDR
    for a in sys.argv[1:]:
        g = gen(a)
        if g: out += g
        else: print('skip', a, file=sys.stderr)
    print(out)


if __name__ == '__main__':
    main()
