#!/usr/bin/env python3
"""Cross-reference helpers for the MWC 1.0.4 binaries.

    python3 xref.py <DIR> strings          strings in DATA with load addresses
    python3 xref.py <DIR> refs <hexaddr>   code sites referencing that address
    python3 xref.py <DIR> callers <hexad>  bsr/jsr sites targeting that address
    python3 xref.py <DIR> ptrtab <hexad>   read a char*[] table at that address
    python3 xref.py <DIR> jumptabs         find jump-table dispatch sites
"""
import sys, os, re, struct

def load(d):
    prg = [f for f in os.listdir(d) if f.upper().endswith(('.PRG', '.TTP'))][0]
    raw = open(os.path.join(d, prg), 'rb').read()
    tlen = struct.unpack_from('>I', raw, 2)[0]
    dlen = struct.unpack_from('>I', raw, 6)[0]
    blen = struct.unpack_from('>I', raw, 10)[0]
    return raw[28+tlen:28+tlen+dlen], tlen, tlen+dlen, tlen+dlen+blen

def lines(d):
    for line in open(os.path.join(d, 'text2.asm')):
        a, mn, op = line.rstrip('\n').split('|', 2)
        yield int(a, 16), mn, op

d = sys.argv[1]; cmd = sys.argv[2]
data, LO, HI, BEND = load(d)

def s_at(a):
    o = a - LO; e = o
    while e < len(data) and data[e] != 0: e += 1
    return data[o:e].decode('latin-1')

if cmd == 'strings':
    cur, st = b'', None
    for i, b in enumerate(data):
        if 32 <= b < 127 or b == 9:
            if st is None: st = i
            cur += bytes([b])
        else:
            if st is not None and len(cur) >= 3:
                print('0x%06X %s %r' % (LO+st, 'Z' if b == 0 else '-', cur.decode('latin-1')))
            cur, st = b'', None
elif cmd == 'refs':
    t = int(sys.argv[3], 16)
    for a, mn, op in lines(d):
        if re.search(r'\$0*%x\b' % t, op, re.I): print('0x%06X  %-9s %s' % (a, mn, op))
elif cmd == 'callers':
    t = int(sys.argv[3], 16)
    for a, mn, op in lines(d):
        if mn.startswith(('bsr','jsr')) and re.match(r'\$0*%x' % t, op.strip(), re.I):
            print('0x%06X  %-9s %s' % (a, mn, op))
elif cmd == 'ptrtab':
    a = int(sys.argv[3], 16); i = 0
    while True:
        v = struct.unpack_from('>I', data, a - LO + i*4)[0]
        if not (LO <= v < HI) or not s_at(v): break
        print('  [%2d] 0x%06X %r' % (i, a+i*4, s_at(v))); i += 1
elif cmd == 'jumptabs':
    L = list(lines(d))
    for i in range(len(L)-2):
        a, mn, op = L[i]
        if mn == 'adda.l' and re.match(r'#\$[0-9a-f]+, a0', op) and \
           L[i+1][1] == 'movea.l' and L[i+1][2] == '(a0), a0' and L[i+2][1] == 'jmp':
            base = int(re.match(r'#\$([0-9a-f]+)', op).group(1), 16)
            bound = next((o for _, m, o in reversed(L[max(0,i-8):i]) if m.startswith('cmpi')), '?')
            print('  dispatch 0x%06X  table 0x%06X  bound %s' % (a, base, bound))
