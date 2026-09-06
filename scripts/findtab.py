import struct, sys, os
# locate runs of longwords in DATA that point at strings in DATA => pointer tables
def run(prg):
    d=open(os.path.join(prg,prg+'.PRG'),'rb').read()
    magic,tlen,dlen,blen,slen,res,flags,absflag=struct.unpack_from('>HIIIIIIH',d,0)
    data=d[28+tlen:28+tlen+dlen]
    lo,hi=tlen,tlen+dlen
    def s(a):
        o=a-lo; e=o
        while e<len(data) and data[e]!=0 and 32<=data[e]<127: e+=1
        return data[o:e].decode('latin-1')
    runs=[]; i=0
    while i+4<=len(data):
        v=struct.unpack_from('>I',data,i)[0]
        if lo<=v<hi and len(s(v))>=1:
            j=i; ptrs=[]
            while j+4<=len(data):
                w=struct.unpack_from('>I',data,j)[0]
                if lo<=w<hi and len(s(w))>=1: ptrs.append((j+lo,w)); j+=4
                else: break
            if len(ptrs)>=6: runs.append((i+lo,ptrs))
            i=j if j>i else i+2
        else: i+=2
    print("### %s  DATA 0x%06X-0x%06X   %d pointer runs (>=6 entries)"%(prg,lo,hi,len(runs)))
    for a,ptrs in runs:
        print("  table @0x%06X  %d entries"%(a,len(ptrs)))
        print("     "+' '.join(repr(s(p))[:18] for _,p in ptrs[:14]))
        if len(ptrs)>14: print("     ... +%d more"%(len(ptrs)-14))
    return runs
for p in sys.argv[1:]: run(p); print()
