#!/usr/bin/env python3
"""Annotated disassembly listing for one of the MWC 1.0.4 binaries.

    python3 show.py <BINARY_DIR> <lo_hex> <hi_hex>
    python3 show.py CC1 0x1000 0x1080

Reads <BINARY_DIR>/text2.asm (addr|mnemonic|operands) and the .PRG beside it,
and annotates any operand that points into DATA with the string found there.
Addresses are load-relative: TEXT starts at 0.
"""
import sys, os, re, struct

def main(d, lo, hi):
    prg = [f for f in os.listdir(d) if f.upper().endswith(('.PRG', '.TTP'))]
    if not prg:
        sys.exit("no .PRG/.TTP in %s" % d)
    raw = open(os.path.join(d, prg[0]), 'rb').read()
    tlen = struct.unpack_from('>I', raw, 2)[0]
    dlen = struct.unpack_from('>I', raw, 6)[0]
    data = raw[28 + tlen: 28 + tlen + dlen]
    LO, HI = tlen, tlen + dlen

    def ann(op):
        out = []
        for m in re.finditer(r'\$([0-9a-fA-F]{4,8})', op):
            v = int(m.group(1), 16)
            if LO <= v < HI:
                o = v - LO
                e = o
                while e < len(data) and data[e] != 0 and 32 <= data[e] < 127:
                    e += 1
                t = data[o:e].decode('latin-1')
                if len(t) >= 2:
                    out.append('"%s"' % t[:46])
        return ('   ; ' + ', '.join(out)) if out else ''

    for line in open(os.path.join(d, 'text2.asm')):
        a, mn, op = line.rstrip('\n').split('|', 2)
        if lo <= int(a, 16) < hi:
            print('%s  %-9s %-32s%s' % (a, mn, op, ann(op)))

if __name__ == '__main__':
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16))
