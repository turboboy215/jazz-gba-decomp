#!/usr/bin/env python3
"""tools/obj_decls.py work.c: prototypes for every sub_ADDR a tools/draft2c.py work file uses that
no include/*.h declares. Parameters come from the calls (an argument `a` = struct Actor *, others
int); the return type from the ROM: after each `bl sub_ADDR`, `lsls r0, r0, #24` means u8, `#16` u16,
a use of r0 means int, otherwise void. Print to stdout; append the result to include/regionb.h."""
import glob, os, re, struct, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
hdr = ''.join(open(f).read() for f in glob.glob(os.path.join(ROOT, 'include', '*.h')))
src = open(sys.argv[1]).read()
rom = open(os.path.join(ROOT, 'baserom.gba'), 'rb').read()


def declared(n):
    return re.search(r'\b%s\s*\(' % n, hdr)


def bl_sites(target):
    """ROM offsets just after every Thumb bl to target, in 08000000-08320000"""
    out = []
    for off in range(0, 0x320000, 2):
        h1, h2 = struct.unpack_from('<HH', rom, off)
        if (h1 & 0xF800) == 0xF000 and (h2 & 0xF800) == 0xF800:
            hi = h1 & 0x7FF
            if hi & 0x400:
                hi -= 0x800
            dest = 0x08000000 + off + 4 + (hi << 12) + ((h2 & 0x7FF) << 1)
            if dest == target:
                out.append(off + 4)
    return out


def ret_type(addr):
    kinds = set()
    for o in bl_sites(addr):
        nxt, = struct.unpack_from('<H', rom, o)
        if nxt == 0x0600:            # lsls r0, r0, #24
            kinds.add('u8')
        elif nxt == 0x0400:          # lsls r0, r0, #16
            kinds.add('u16')
        elif (nxt & 0xFF00) == 0x2800 or (nxt & 0xFFC7) == 0x1C00 or (nxt & 0xFFC0) == 0x4280:
            kinds.add('int')         # cmp r0, #N / adds rX, r0, #0 / cmp r0, rX
    for k in ('u8', 'u16', 'int'):
        if k in kinds:
            return k
    return 'void'


srcdefs = {}
for f in glob.glob(os.path.join(ROOT, 'src', '**', '*.c'), recursive=True):
    for m in re.finditer(r'^((?:static )?[\w ]+?\**) ?(sub_[0-9A-F]{8})\((.*)\)$', open(f).read(), re.M):
        srcdefs[m.group(2)] = '%s %s(%s)' % (m.group(1).replace('static ', '').strip(), m.group(2), m.group(3))
defs = {m.group(2): m.group(0) for m in re.finditer(r'^(\w+) (sub_[0-9A-F]{8})\((.*)\)$', src, re.M)}
names = sorted(set(re.findall(r'\b(sub_[0-9A-F]{8})\b', src)))
for n in names:
    if declared(n):
        continue
    addr = int(n[4:], 16)
    if n in srcdefs:
        print(srcdefs[n] + ';')
        continue
    if n in defs:
        sig = defs[n]
        rt = sig.split()[0]
        if rt != 'void':
            sig = ret_type(addr) + sig[len(rt):]
        print(sig + ';')
        continue
    m = re.search(r'\b%s\(([^;]*?)\);' % n, src)
    if not m:
        m = re.search(r'\b%s\(([^)]*)\)' % n, src)
    args = []
    if m and m.group(1).strip():
        depth, cur = 0, ''
        for ch in m.group(1):
            if ch == ',' and depth == 0:
                args.append(cur.strip()); cur = ''
                continue
            depth += ch == '('
            depth -= ch == ')'
            cur += ch
        args.append(cur.strip())
    ps = ['struct Actor *a' if x == 'a' else 'int' for x in args] or ['void']
    print('%s %s(%s);' % (ret_type(addr), n, ', '.join(ps)))
