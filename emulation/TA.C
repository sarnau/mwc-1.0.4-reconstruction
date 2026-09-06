/* ONE jump to L, and matching code IMMEDIATELY BEFORE L.
   commonseq cannot fire (it needs two bras to the same label),
   so only crossjump can.  GUIDE: crossjump keeps the copy
   ADJACENT TO THE TARGET LABEL -- i.e. the LATER copy (B). */
extern int g();
int f(c) int c;
{
    if (c == 0) goto skip;
    g(); g();          /* copy A -- earliest, ends in a jump to L */
    goto L;
skip:
    g(); g();          /* copy B -- immediately before L */
L:
    return 5;
}
