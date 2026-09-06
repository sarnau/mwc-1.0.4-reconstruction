import re,sys,struct
prg=sys.argv[1]
calls={}
lines=[]
for line in open(prg+'/text2.asm'):
    a,mn,op=line.rstrip('\n').split('|',2)
    av=int(a,16); lines.append((av,mn,op))
    if mn.startswith(('bsr','jsr')):
        m=re.match(r'\$([0-9a-fA-F]+)',op)
        if m: calls.setdefault(int(m.group(1),16),[]).append(av)
links={a for a,mn,op in lines if mn.startswith('link')}
tlen=max(a for a,_,_ in lines)+2
starts=sorted(set(calls)|{0})
out=["%-8s %-5s %-4s %-6s %s"%("ADDR","REFS","LNK","SIZE","top callers")]
for i,s in enumerate(starts):
    end=starts[i+1] if i+1<len(starts) else tlen
    cs=sorted(set(calls.get(s,[])))
    out.append("%06X  %4d  %-3s %6d  %s"%(s,len(cs),'L' if s in links else '',end-s,
        ' '.join('%06X'%c for c in cs[:6])))
open(prg+'/funcmap.txt','w').write('\n'.join(out))
print("%s: %d functions, %d with link frames, largest %d bytes"%(
    prg,len(starts),sum(1 for s in starts if s in links),
    max((starts[i+1] if i+1<len(starts) else tlen)-s for i,s in enumerate(starts))))
