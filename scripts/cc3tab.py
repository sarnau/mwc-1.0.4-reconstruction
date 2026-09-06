import struct
d=open('CC3/CC3.PRG','rb').read()
tlen=struct.unpack_from('>I',d,2)[0]; dlen=struct.unpack_from('>I',d,6)[0]
data=d[28+tlen:28+tlen+dlen]; lo=tlen; hi=tlen+dlen
def S(a):
    o=a-lo; e=o
    while e<len(data) and data[e]!=0: e+=1
    return data[o:e].decode('latin-1')
def Lg(a): return struct.unpack_from('>I',data,a-lo)[0]
def ptrtab(addr,label,extend_back=True):
    a=addr
    if extend_back:
        while a-4>=lo:
            v=Lg(a-4)
            if lo<=v<hi and S(v): a-=4
            else: break
    ents=[]
    while a<hi-4:
        v=Lg(a)
        if lo<=v<hi and S(v): ents.append((a,S(v))); a+=4
        else: break
    print("%s  @0x%06X  %d entries x 4 bytes (char *[])"%(label,ents[0][0],len(ents)))
    for i,(ad,s) in enumerate(ents): print("   [%2d] 0x%06X %r"%(i,ad,s))
    print()
    return ents
ptrtab(0x003DC2,"CC3 NODE / RECORD TYPE NAMES")
ptrtab(0x004008,"CC3 TYPE NAMES")
ptrtab(0x004060,"CC3 STORAGE-CLASS NAMES")
ptrtab(0x004884,"CC3 SECTION DIRECTIVES")
ptrtab(0x004A98,"CC3 OPERATOR NAMES")
ptrtab(0x004C34,"CC3 SEGMENT NAMES")
ptrtab(0x004D14,"CC3 REGISTER NAMES")
ptrtab(0x004DC8,"CC3 OPERAND SIZE/KIND CODES")
