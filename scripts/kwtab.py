import struct, sys
def load(prg):
    d=open(prg+'/'+prg+'.PRG','rb').read()
    tlen=struct.unpack_from('>I',d,2)[0]; dlen=struct.unpack_from('>I',d,6)[0]
    return d[28+tlen:28+tlen+dlen], tlen, tlen+dlen
data,lo,hi=load('CC0')
def S(a):
    o=a-lo; e=o
    while e<len(data) and data[e]!=0: e+=1
    return data[o:e].decode('latin-1')
def Lg(a): return struct.unpack_from('>I',data,a-lo)[0]
def Wd(a): return struct.unpack_from('>H',data,a-lo)[0]
END=0xAA08            # 6 zero bytes terminate the table
a=END-6; ents=[]
while a>lo:
    p=Lg(a)
    if not (lo<=p<hi): break
    nm=S(p)
    if not nm or not (nm[0].isalpha() or nm[0]=='_'): break
    ents.append((a,nm,Wd(a+4))); a-=6
ents.reverse()
print("CC0 KEYWORD TABLE  @ 0x%06X .. 0x%06X   %d entries, 6 bytes each"%(ents[0][0],END,len(ents)))
print("  struct kw { char *k_name; short k_token; };   /* NULL-terminated */")
print("  string pool packed immediately after the table at 0x%06X\n"%0xAA0E)
print("  %-8s %-12s %-5s %s"%("addr","keyword","token","hex"))
for a,nm,tok in ents:
    print("  0x%06X %-12r %-5d 0x%02X"%(a,nm,tok,tok))
print("\n  token range: %d..%d (plus sizeof=%d)"%(
    min(t for _,_,t in ents if t!=68), max(t for _,_,t in ents), 68))
