#!/usr/bin/env python3
"""
libcsweep.py - match every shipped archive against every reconstructed binary,
and cross-check each binary's libc boundary while doing it.

WHAT IT IS FOR
--------------
scripts/libcmatch.py names the library objects inside one binary. This runs it
over all of them at once, which turns it into a *validation* tool: each
binary's libc boundary was derived independently, by following its call graph,
so if the matcher ever names a library object BELOW a boundary, either that
boundary is wrong or the match is a false positive. Both are worth knowing.

RESULT AS OF THIS WRITING
-------------------------
523 objects identified across 11 binaries; **none below any boundary**. And
every match came from LIBC.A - nothing links LIBM.A, LIBAES.A or LIBVDI.A, so
no binary in this toolchain does floating-point arithmetic through the library
and none is a GEM application.

A NOTE ON THE BOUNDARY VALUES
-----------------------------
BOUND holds the **first libc address**, not the last byte of the binary's own
code. Every value below was checked against that binary's own documentation.
CC3 was initially entered as 0x00181F - the last byte of cc3 proper - which is
off by one; the correct first-libc address is 0x001820. Re-running with the
stricter value changed nothing, but the distinction matters if you add a
binary: get it wrong in the other direction and a real match gets excluded.

USAGE
    scripts/libcsweep.py            # run from the CCn-reconstructed directory
"""
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__))))
from libcmatch import load_archive, masked_find
ARCH = {'LIBC':'../disk1/LIBC.A','LIBM':'../disk1/LIBM.A','LIBAES':'../disk2/LIBAES.A','LIBVDI':'../disk2/LIBVDI.A'}
BOUND = {'CPP':0x002668,'CC0':0x007DA8,'CC1':0x007B2A,'CC2':0x00484E,'CC3':0x001820,
         'AS':0x003DD8,'LD':0x00311C,'AR':0x001DA2,'DB':0x005638,'ME':0x005E96,'MAKE':0x001C68}
objs={}
for tag,path in ARCH.items():
    if not os.path.exists(path): continue
    for nm,v in load_archive(path).items():
        if v[1].count(1) >= 24:
            objs[f"{tag}:{nm}"]=v
print(f"# {len(objs)} library objects with >=24 distinguishing bytes, from {len(ARCH)} archives\n")
print(f"{'binary':<6}{'boundary':>10}{'named':>7}{'below':>7}  archives used")
for b,bd in BOUND.items():
    p=f"{b}/text.bin"
    if not os.path.exists(p): continue
    t=open(p,'rb').read(); hits=[]
    for nm,(tx,mk) in objs.items():
        j=t.find(tx); kind='exact'
        if j<0: j=masked_find(t,tx,mk); kind='masked'
        if j>=0: hits.append((j,nm,len(tx),kind))
    hits.sort()
    below=[h for h in hits if h[0]<bd]
    used=sorted({n.split(':')[0] for _,n,_,_ in hits})
    print(f"{b:<6}{bd:>#10x}{len(hits):>7}{len(below):>7}  {','.join(used)}"
          + ("" if not below else "   <-- "+", ".join(f"{n}@{a:#x}" for a,n,_,_ in below[:3])))
    with open(f"{b}/libc-map.txt","w") as f:
        f.write(f"# Library objects identified in {b} by scripts/libcmatch.py\n")
        f.write(f"# Archives: {', '.join(ARCH)}   min distinguishing bytes: 24\n")
        f.write(f"# First libc address: {bd:#08x}.  Everything BELOW that is this\n")
        f.write(f"# binary's own code and should NOT appear in this listing.\n\n")
        for a,n,l,k in hits:
            flag = "   <-- BELOW BOUNDARY, verify" if a<bd else ""
            f.write(f"0x{a:06X}  {n:<22} {l:>6} bytes  {k}{flag}\n")
