#!/usr/bin/env python3
"""tools/asm_inventory.py LO HI: functions still in asm/ between two addresses, with instruction count and callees
(one line each: ADDR NAME COUNT CALLEES; last line: function count and total). Feed column 1 to tools/draft2c.py."""
import re, glob, collections, sys
lo,hi=int(sys.argv[1],16),int(sys.argv[2],16)
names={}
for l in open('names.txt'):
    p=l.split()
    if len(p)>=2 and re.match(r'^[0-9A-Fa-f]{8}$',p[0]): names[p[1]]=p[0]
funcs=[]
for f in sorted(glob.glob('asm/code_*.s')):
    t=open(f).read()
    labs=re.findall(r'\.global (\w+)\n\t\.thumb_func\n\1:\n(.*?)(?=\n\t\.global|\Z)',t,re.S)
    for name,body in labs:
        m=re.match(r'sub_([0-9A-F]{8})',name)
        addr=int(m.group(1),16) if m else (int(names[name],16) if name in names else None)
        if addr is None or not(lo<=addr<hi): continue
        calls=re.findall(r'bl (\w+)',body)
        n=len([x for x in body.split('\n') if x.startswith('\t') and not x.startswith('\t.')])
        funcs.append((addr,name,n,calls))
funcs.sort()
for a,nm,n,c in funcs:
    print('%08X %-28s %4d %s'%(a,nm,n,' '.join(dict.fromkeys(c))))
print(len(funcs),sum(f[2] for f in funcs))
