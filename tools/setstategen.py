#!/usr/bin/env python3
"""tools/setstategen.py ADDR... > work/setstate.c: C drafts for the per-type SetState functions (session 13).

Shape: `a->unk7 = state; switch (state) { case N: a->unkC8 = (void *)CB; break; ... }`, compiled to a
jump table in the ROM rodata (`ldr r1, =TABLE`, base from `subs r0, r1, #K`, size from `cmp r0, #M`).
Each case target is read from the table in baserom.gba; a target that is the function's `bx lr` is no case.
A target with another shape (e.g. the gPlayer.unk5A tests in 082ED38C) is emitted as a TODO comment.
Each section carries `rodata=TABLE` for tools/batch_check.py.
"""
import re, subprocess, struct, sys

ROM = open('baserom.gba', 'rb').read()

def word(addr):
    return struct.unpack_from('<I', ROM, addr - 0x08000000)[0]

def dis(a):
    out = subprocess.run(['python3', 'tools/disasm.py', a], capture_output=True, text=True).stdout
    L = []
    for l in out.splitlines():
        m = re.match(r'([0-9A-F]{8}):\s+(.*)', l)
        if m:
            L.append((int(m.group(1), 16), m.group(2).strip()))
    return L

def gen(a):
    L = dis(a)
    D = dict(L)
    base = 0; size = None; table = None; ret = None; saves_prev = False
    for addr, ins in L[:12]:
        m = re.match(r'subs\s+r0, r1, #(\d+)', ins)
        if m: base = int(m.group(1))
        m = re.match(r'cmp\s+r[01], #(\d+)', ins)
        if m and size is None: size = int(m.group(1)) + 1
        m = re.match(r'ldr r1, =0x([0-9A-F]+)', ins)
        if m: table = int(m.group(1), 16)
        if re.match(r'ldrb\s+r3, \[r[23], #7\]', ins): saves_prev = True
    for addr, ins in L:
        if ins.startswith('bx'): ret = addr
    if table is None or size is None:
        sys.stderr.write('%s: no jump table\n' % a); return None
    cases = {}
    for i in range(size):
        t = word(table + 4 * i) & ~1
        if t == ret: continue
        cases.setdefault(t, []).append(i + base)
    out = ['//@ %s sub_%s rodata=0x%08X' % (a, a, table),
           'void sub_%s(struct Actor *a, int state)' % a, '{']
    if saves_prev: out.append('    u8 prev = a->unk7;')
    out += ['    a->unk7 = state;', '    switch (state) {']
    for t in sorted(cases):
        for c in cases[t]: out.append('    case %d:' % c)
        cb = None
        seq = [ins for addr, ins in L if addr >= t][:4]
        if len(seq) >= 3 and seq[0].startswith('adds\tr1, r') and seq[1] == 'adds\tr1, #200':
            m = re.match(r'ldr r0, =0x([0-9A-F]+)', seq[2])
            if m: cb = m.group(1)
        if cb: out.append('        a->unkC8 = (void *)0x%s;' % cb)
        else: out.append('        /* TODO: target %08X */' % t)
        out.append('        break;')
    out += ['    }', '}']
    return '\n'.join(out)

if __name__ == '__main__':
    print('#include "global.h"\n#include "actor.h"\n#include "regionb.h"')
    for a in sys.argv[1:]:
        c = gen(a)
        if c: print(c)
