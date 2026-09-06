#!/usr/bin/env python3
"""Split a GEMDOS 0x601A executable and disassemble its TEXT segment.

    python3 disasm.py CC.TTP           -> text.bin data.bin text.asm strings.txt

Addresses are load-relative: TEXT starts at 0, DATA at tlen, BSS after that,
which is how the relocated absolute references in the code read.
"""
import sys, struct, capstone

def main(path):
    d = open(path, 'rb').read()
    magic, tlen, dlen, blen, slen, res, flags, absflag = struct.unpack_from('>HIIIIIIH', d, 0)
    if magic != 0x601A:
        sys.exit('not a GEMDOS executable (magic 0x%04X)' % magic)
    HDR = 28
    text = d[HDR:HDR+tlen]
    data = d[HDR+tlen:HDR+tlen+dlen]
    open('text.bin', 'wb').write(text)
    open('data.bin', 'wb').write(data)
    print('TEXT 0x%06X  DATA 0x%06X  BSS 0x%06X..0x%06X  symtab=%d'
          % (tlen, tlen, tlen+dlen, tlen+dlen+blen, slen))

    md = capstone.Cs(capstone.CS_ARCH_M68K,
                     capstone.CS_MODE_BIG_ENDIAN | capstone.CS_MODE_M68K_000)
    addr, out = 0, []
    while addr < len(text):
        got = False
        for ins in md.disasm(text[addr:], addr, count=1):
            out.append('%06X|%s|%s' % (ins.address, ins.mnemonic, ins.op_str))
            addr += ins.size
            got = True
            break
        if not got:      # data in the middle of TEXT (jump tables etc.)
            out.append('%06X|.dc.w|0x%04x' % (addr, struct.unpack_from('>H', text, addr)[0]))
            addr += 2
    open('text2.asm', 'w').write('\n'.join(out))
    print('%d lines of disassembly' % len(out))

    with open('strings.txt', 'w') as f:
        cur, start = b'', None
        for i, b in enumerate(data):
            if 32 <= b < 127 or b == 9:
                if start is None:
                    start = i
                cur += bytes([b])
            else:
                if start is not None and len(cur) >= 3:
                    f.write('0x%06X %s %r\n' % (tlen+start, 'Z' if b == 0 else '-',
                                                cur.decode('latin-1')))
                cur, start = b'', None

if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'CC.TTP')
