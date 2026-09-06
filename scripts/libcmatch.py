#!/usr/bin/env python3
"""
libcmatch.py - name the bundled libc inside any Mark Williams C binary by
matching it against the shipped library archive.

THE IDEA
--------
Every MWC .PRG statically links objects out of `disk1/LIBC.A`. Those objects
are still on the distribution disk, with their names. So the libc half of a
stripped binary does not have to be reverse-engineered at all - it can be
matched.

Link-time relocation is the only obstacle: a `jsr` target or an absolute
address is patched when the object is linked, so the linked bytes differ from
the archived ones. We know the relocation format, so we can compute exactly
which bytes were patched and ignore them:

    record = byte type | long address | word symbol index (only if type&0x0F == 7)
    width  = 4 if type&0x40 else 2 if type&0x20 else 1

Masking those spans and matching the rest raises the hit rate from ~8 objects
per binary to ~50. That is itself a strong check on the relocation format: if
the record size or the class-nibble test were wrong, the masks would land on
the wrong bytes and the matches would not appear.

FALSE POSITIVES - READ THIS
---------------------------
After masking, some objects have almost no distinguishing content left.
`getc.o` is 20 bytes:

    link a6,#0 / move.l 8(a6),-(a7) / jsr <masked> / addq #4,a7 / unlk / rts

i.e. `getc(fp) { return fgetc(fp); }`. Mask the call target and what remains
matches ANY one-argument forwarding wrapper. It duly produced a bogus hit
inside DB.PRG's own code. Hence --min-bytes (default 24): an object must keep
at least that many unmasked bytes to be reported. At 24 every reported match
in all seven binaries tested landed above that binary's independently derived
libc boundary, and the bogus one disappeared.

Raise the threshold if you see implausible hits; lower it only if you are
prepared to check each match by hand.

USAGE
    scripts/libcmatch.py LIBC.A BIN/text.bin [--min-bytes N] [--boundary 0xNNNN]
"""
import struct, os, re, sys, argparse

def swl(b): return struct.unpack('>I', bytes([b[1], b[0], b[3], b[2]]))[0]
def sww(b): return struct.unpack('>H', bytes([b[1], b[0]]))[0]

def load_archive(path):
    """Return {member: (text, mask)}; mask byte 1 = compare it, 0 = relocated."""
    d = open(path, 'rb').read()
    if d[:2] != b'\x5d\xff':
        sys.exit("not an MWC archive (magic should be 5D FF = 0177535)")
    off, members = 2, []
    while off + 28 <= len(d):
        h = d[off:off+28]
        nm = h[:14].split(b'\0')[0].decode('latin1')
        sz = swl(h[24:28])
        if sz <= 0 or off + 28 + sz > len(d): break
        members.append((nm, off+28, sz)); off += 28 + sz
    objs = {}
    for nm, st, sz in members:
        if not nm.endswith('.o'): continue
        o = d[st:st+sz]
        if len(o) < 48 or sww(o[0:2]) != 0x0107: continue
        hlen = sww(o[6:8])
        sizes = [swl(o[8+4*i:12+4*i]) for i in range(10)]
        segtot, symsz, relsz = sum(sizes[0:7]), sizes[7], sizes[8]
        text = o[hlen:hlen+sizes[0]]
        rel  = o[hlen+segtot+symsz : hlen+segtot+symsz+relsz]
        mask = bytearray(b'\x01' * len(text))
        i = 0
        while i + 5 <= len(rel):
            typ = rel[i]; addr = swl(rel[i+1:i+5]); i += 5
            if (typ & 0x0F) == 7: i += 2        # external: symbol index follows
            w = 4 if (typ & 0x40) else (2 if (typ & 0x20) else 1)
            for k in range(addr, min(addr+w, len(text))):
                if 0 <= k < len(text): mask[k] = 0
        if len(text) >= 12:
            objs[nm] = (text, bytes(mask))
    return objs

def masked_find(hay, needle, mask):
    runs = [(m.start(), m.end()) for m in re.finditer(b'\x01+', mask)]
    if not runs: return -1
    s, e = max(runs, key=lambda r: r[1]-r[0])
    if e - s < 8: return -1
    anc, start, n = needle[s:e], 0, len(needle)
    while True:
        j = hay.find(anc, start)
        if j < 0: return -1
        base = j - s
        if base >= 0 and base + n <= len(hay) and \
           all(mask[k] == 0 or hay[base+k] == needle[k] for k in range(n)):
            return base
        start = j + 1

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('archive'); ap.add_argument('textbin')
    ap.add_argument('--min-bytes', type=int, default=24)
    ap.add_argument('--boundary', default=None,
                    help='hex libc boundary; matches below it are flagged')
    a = ap.parse_args()
    objs = load_archive(a.archive)
    kept = {n: v for n, v in objs.items() if v[1].count(1) >= a.min_bytes}
    t = open(a.textbin, 'rb').read()
    bd = int(a.boundary, 16) if a.boundary else None
    hits = []
    for nm, (tx, mk) in kept.items():
        j = t.find(tx); kind = 'exact'
        if j < 0:
            j = masked_find(t, tx, mk); kind = 'masked'
        if j >= 0: hits.append((j, nm, len(tx), kind))
    hits.sort()
    print(f"# {a.textbin}: {len(t)} bytes TEXT")
    print(f"# archive {a.archive}: {len(objs)} objects, "
          f"{len(kept)} with >= {a.min_bytes} distinguishing bytes")
    print(f"# {len(hits)} identified\n")
    for j, nm, l, kind in hits:
        flag = ''
        if bd is not None and j < bd:
            flag = '   <-- BELOW the stated libc boundary: verify by hand'
        print(f"0x{j:06X}  {nm:<16} {l:>6} bytes  {kind}{flag}")

if __name__ == '__main__':
    main()
