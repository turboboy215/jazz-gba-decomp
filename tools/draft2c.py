#!/usr/bin/env python3
"""tools/draft2c.py ADDR...: turn Ghidra drafts (decomp/drafts/clean/ADDR.c) of Actor functions into
work-file C sections in the project style (struct Actor fields, &a->sprite, inlined call temps).

The first parameter `a0` is taken as `struct Actor *a`; further int params stay `int aN`. Output
goes to stdout as `//@ ADDR sub_ADDR` sections for tools/batch_check.py; anything the converter
cannot express (an offset with no Actor field, an unknown type) is left as a raw cast so the
section fails to compile and is easy to spot. A first draft, not a decompiler: check every match.
"""
import re, sys, os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CUR = 'Actor'
RENAMES = {'030028FC': 'gShots_030028FC', '0835F2E4': 'gSong_0835F2E4', '030046E0': 'gGaxParams_030046E0',
           '0300250C': 'gPlayer_0300250C'}
HDR = ''
import glob

# offset -> (name, type, is_array, count) per struct, parsed from the headers
SIZES = {'u8': 1, 's8': 1, 'u16': 2, 's16': 2, 'u32': 4, 's32': 4}


def parse_struct(path, sname):
    txt = open(os.path.join(ROOT, path)).read()
    i = txt.index('struct %s {' % sname)
    body = txt[i:txt.index('\n};', i)]
    fields, off = {}, 0
    for line in body.split('\n')[1:]:
        line = line.split('/*')[0].strip()
        if not line:
            continue
        m = re.match(r'struct (\w+) (\w+);', line)
        if m:
            fields[off] = (m.group(2), 'struct ' + m.group(1), False, 1)
            off += {'Sprite': 0x64}[m.group(1)]
            continue
        m = re.match(r'(?:struct )?(\w+)\s*(\*?)\s*\(?\*?(\w+)\)?(\[(.*?)\])?(\(.*\))?;', line)
        if not m:
            continue
        t, ptr, name, arr, n, fn = m.groups()
        if fn or ptr or line.startswith('struct'):
            sz, t = 4, 'ptr'
        else:
            sz = SIZES.get(t, 4)
        if arr:
            n = n.replace('SPRITE_MAX_LAYERS', '6')
            cnt = eval(n)
            fields[off] = (name, t, True, cnt)
            off += sz * cnt
        else:
            fields[off] = (name, t, False, 1)
            off += sz
    return fields


STRUCTS = {
    'Actor': parse_struct('include/actor.h', 'Actor'),
    'Shot': parse_struct('include/actor.h', 'Shot'),
    'Sprite': parse_struct('include/sprite.h', 'Sprite'),
}
FIELDS = STRUCTS['Actor']


def field_in(sname, off, base):
    F = STRUCTS[sname]
    for o, (n, t, arr, cnt) in sorted(F.items()):
        sz = SIZES.get(t, 4) if not t.startswith('struct') else 0x64
        if o == off and not t.startswith('struct'):
            return base + n
        if t.startswith('struct') and o <= off < o + sz:
            sub = field_in(t.split()[1], off - o, base + n + '.')
            return sub
        if arr and o <= off < o + cnt * sz and (off - o) % sz == 0:
            return '%s%s[%d]' % (base, n, (off - o) // sz)
    return None


ESC = {'0': 0, 'a': 7, 'b': 8, 't': 9, 'n': 10, 'v': 11, 'f': 12, 'r': 13, '\\': 92, "'": 39}


def charlit(m):
    s = m.group(1)
    if s.startswith('\\x'):
        v = int(s[2:], 16)
    elif s.startswith('\\'):
        v = ESC.get(s[1:], None)
        if v is None:
            return m.group(0)
    else:
        v = ord(s)
    if v > 127:
        v -= 256
    return str(v)


def field(off):
    return field_in(CUR, off, 'a->')


def num(s):
    return int(s, 16) if s.startswith('0x') else int(s)


def reindent(body):
    out, depth, pend = [], 1, 0
    for ln in body.split('\n'):
        t = ln.strip()
        if not t:
            continue
        t = re.sub(r',(?=\S)', ', ', t)
        if t.startswith('}'):
            depth -= 1
        out.append('    ' * (depth + pend) + t)
        if t.endswith('{'):
            depth += 1
            pend = 0
        elif re.match(r'(if|while|for)\b.*\)$', t) or t in ('else', '} else') or re.match(r'(\} )?else if .*\)$', t):
            pend += 1
        else:
            pend = 0
    return '\n'.join(out) + '\n'


def convert(addr):
    src = open(os.path.join(ROOT, 'decomp/drafts/clean/%s.c' % addr)).read()
    src = re.sub(r'/\*.*?\*/', '', src)
    src = re.sub(r"'(\\x[0-9a-fA-F]{2}|\\.|.)'", charlit, src)
    global CUR
    offs = [num(x) for x in re.findall(r'\(a0 \+ (0x[0-9a-fA-F]+|\d+)\)', src)]
    def miss(sn):
        return sum(1 for o in offs if field_in(sn, o, '') is None)
    shotish = any(o in (0x14, 0x18, 0x8C, 0x90, 0x94) for o in offs) or re.search(r'\ba0 \+ 0x28\b', src)
    CUR = 'Shot' if shotish and miss('Shot') <= miss('Actor') else 'Actor'
    # globals
    src = src.replace('bool ', 'u8 ').replace('(bool *)', '(u8 *)')
    src = re.sub(r'\*\((\w+ ?\**) \*\)\(\(&gUnk_0300250C\) \+ (0x[0-9a-fA-F]+|\d+)\)',
                 lambda mm: field_in('Actor', num(mm.group(2)), 'gPlayer_0300250C.') or mm.group(0), src)
    for t in re.findall(r'(\w+) = \(&gUnk_0300250C\);', src):
        if len(re.findall(r'\b%s = ' % t, src)) == 1:
            src = re.sub(r'\n\s*%s = \(&gUnk_0300250C\);' % t, '', src)
            src = re.sub(r'\*\((\w+ ?\**) \*\)\(%s \+ (0x[0-9a-fA-F]+|\d+)\)' % t,
                         lambda mm: field_in('Actor', num(mm.group(2)), 'gPlayer_0300250C.') or mm.group(0), src)
            src = re.sub(r'\b%s\b' % t, '(&gPlayer_0300250C)', src)
    src = src.replace('(&gUnk_0300250C)', '&gPlayer_0300250C')
    src = src.replace('(&gUnk_030046E0)', '&gGaxParams_030046E0')
    src = re.sub(r'\*\(&(gUnk_\w+)\)', r'\1', src)
    for k, v in RENAMES.items():
        src = src.replace('(&gUnk_%s)' % k, '&' + v).replace('&gUnk_%s' % k, '&' + v).replace('gUnk_' + k, v)
    # ROM / VRAM / palette addresses as casts, IO registers as volatile u16
    src = re.sub(r'([(,]\s*)\(&gUnk_(0[5-9][0-9A-F]{6})\)(?=\s*[,)])', r'\1(void *)0x\2', src)
    src = re.sub(r'([(,]\s*)&gUnk_(0[5-9][0-9A-F]{6})(?=\s*[,)])', r'\1(void *)0x\2', src)
    src = re.sub(r'\(&gUnk_(0[5-9][0-9A-F]{6})\)', r'((u8 *)0x\1)', src)
    src = re.sub(r'&gUnk_(0[5-9][0-9A-F]{6})\b', r'((u8 *)0x\1)', src)
    src = re.sub(r'\(&gUnk_(04[0-9A-F]{6})\)', r'((vu16 *)0x\1)', src)
    src = re.sub(r'\bgUnk_(04[0-9A-F]{6})\b', r'(*(vu16 *)0x\1)', src)
    src = re.sub(r'\(&(gUnk_0[23][0-9A-F]{6})\)', r'\1', src)
    src = re.sub(r'\bfalse\b', '0', src)
    src = re.sub(r'\btrue\b', '1', src)
    src = src.replace('(code *)', '(void (*)(void))').replace('code *', 'void (*)(void)')
    # signature
    m = re.search(r'^(\w+) (sub_\w+)\((.*?)\)\s*\{', src, re.M | re.S)
    ret, name, params = m.groups()
    ps = [p.strip() for p in params.split(',') if p.strip() and p.strip() != 'void']
    newps = []
    for i, p in enumerate(ps):
        if i == 0 and p.endswith('a0'):
            newps.append('struct %s *a' % CUR)
        else:
            newps.append('int ' + p.split()[-1])
    body = src[m.end():]
    body = body[:body.rindex('}')]
    # field accesses
    def acc(mm):
        off = num(mm.group(2))
        f = field(off)
        return f if f else mm.group(0)
    body = re.sub(r'\*\((\w+ ?\**) \*\)\(a0 \+ (0x[0-9a-fA-F]+|\d+)\)', acc, body)
    body = re.sub(r'\*\((\w+ ?\**) \*\)a0\b', lambda mm: 'a->' + FIELDS[0][0], body)
    def addr_of(mm):
        off = num(mm.group(1))
        F = STRUCTS[CUR]
        if off in F and F[off][1].startswith('struct'):
            return '&a->' + F[off][0]
        f = field(off)
        return '&' + f if f else mm.group(0)
    body = re.sub(r'\ba0 \+ (0x[0-9a-fA-F]+|\d+)\b', addr_of, body)
    body = re.sub(r'\ba0\b', 'a', body)
    # c = f(...); if (c == 0)  ->  if (!f(...))
    body = re.sub(r'(\w+) = (\w+\([^;]*\));\n(\s*)if \(\1 == 0\)', r'\3if (!\2)', body)
    body = re.sub(r'(\w+) = (\w+\([^;]*\));\n(\s*)if \(\1 != 0\)', r'\3if (\2)', body)
    # (i = f(a)) == 1 && (i = g(a), i == 1)
    body = re.sub(r'(\w+) = (\w+\([^;]*\));\n(\s*)if \(\(\1 == 1\) && \(\1 = (\w+\([^;]*?\)), \1 == 1\)\)',
                  r'\3if (\2 == 1 && \4 == 1)', body)
    body = re.sub(r'(\w+) = (\w+\([^;]*\));\n(\s*)if \(\1 == (-?\w+)\)', r'\3if (\2 == \4)', body)
    # s = a->f + 1; a->f = s; if (s < N)  ->  if (++a->f < N)
    body = re.sub(r'(\w+) = (a->\w+) \+ 1;\n\s*\2 = \1;\n(\s*)if \((\d+) < \1\)', r'\3if (++\2 > \4)', body)
    body = re.sub(r'(\w+) = (a->\w+) \+ 1;\n\s*\2 = \1;\n(\s*)if \(\1 < (\d+)\)', r'\3if (++\2 < \4)', body)
    body = re.sub(r'(\w+) = (a->\w+) \+ 1;\n\s*\2 = \1;\n(\s*)if \(\1 (\S+) (\w+)\)', r'\3if (++\2 \4 \5)', body)
    # N < x  ->  x > N
    body = re.sub(r'if \((-?\d+) < ([^()]+?)\)', r'if (\2 > \1)', body)
    body = re.sub(r'if \((-?\d+) > ([^()]+?)\)', r'if (\2 < \1)', body)
    # temps that alias &a->sprite
    for t in re.findall(r'(\w+) = &a->sprite;', body):
        if len(re.findall(r'\b%s = ' % t, body)) != 1:
            continue
        body = re.sub(r'\n\s*\w+ %s;' % t, '', body)
        body = body.replace('  %s = &a->sprite;\n' % t, '')
        body = re.sub(r'\b%s\b' % t, '&a->sprite', body)
    # hex -> decimal for small values
    body = re.sub(r'\b0x([0-9a-fA-F]+)\b', lambda mm: str(int(mm.group(1), 16)) if int(mm.group(1), 16) < 0x10000 else mm.group(0), body)
    body = body.replace('return;\n', '')
    # drop unused local declarations
    lines = body.split('\n')
    out = []
    for ln in lines:
        d = re.match(r'\s*(char|short|int|u8|u16|u32|uint|byte|ushort|undefined\d?|bool) (\w+);', ln)
        if d and len(re.findall(r'\b%s\b' % d.group(2), body)) == 1:
            continue
        out.append(ln)
    body = '\n'.join(out)
    body = re.sub(r'\n\s*\n', '\n', body)
    # braces: single-statement blocks -> no braces
    body = re.sub(r'\{\n(\s*)([^\n{}]*;)\n\s*\}', r'\n\1\2', body)
    body = re.sub(r'\}\s*\n\s*else', '} else', body)
    body = reindent(body)
    rtype = 'void' if 'return ' not in body else 'int'
    sig = '%s %s(%s)' % (rtype, name, ', '.join(newps))
    hm = re.search(r'^([\w ]+?\**) ?%s\(([^;]*)\);' % name, HDR, re.M)
    if hm and hm.group(2).count(',') == len(newps) - 1:
        hps = [x.strip() for x in hm.group(2).split(',')]
        ps2 = []
        TYPES = {'u8', 's8', 'u16', 's16', 'u32', 's32', 'int', 'char', 'short', 'long', 'unsigned', 'signed', 'void'}
        for hp, np_ in zip(hps, newps):
            pn = np_.split()[-1].lstrip('*')
            toks = re.findall(r'\w+|\*+|\(|\)|\[|\]', hp)
            if len(toks) > 1 and re.match(r'\w+$', toks[-1]) and toks[-1] not in TYPES and toks[-2] != 'struct':
                hp = hp[:hp.rindex(toks[-1])].rstrip()
            ps2.append(hp + ('' if hp.endswith('*') else ' ') + pn)
        sig = '%s %s(%s)' % (hm.group(1).strip(), name, ', '.join(ps2))
        if hm.group(1).strip() == 'void':
            body = re.sub(r'return [^;]*;', 'return;', body)
    return '//@ %s %s\n%s\n{\n%s}\n' % (addr, name, sig, body)


if __name__ == '__main__':
    HDR = ''.join(open(f).read() for f in glob.glob(os.path.join(ROOT, 'include', '*.h')))
    for a in sys.argv[1:]:
        try:
            print(convert(a.upper()))
        except Exception as e:
            sys.stderr.write('%s: %s\n' % (a, e))
